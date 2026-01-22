import 'dart:io';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/utils/logger.dart';
import '../../core/utils/text_utils.dart';
import '../../data/models/doc_session.dart';
import 'reader_state.dart';
import 'service_providers.dart';
import 'speech_controller.dart';

part 'document_controller.g.dart';

/// Controller for document operations
@riverpod
class DocumentController extends _$DocumentController {
  @override
  void build() {}

  /// Pick and load document
  Future<void> pickDocument() async {
    final notifier = ref.read(readerNotifierProvider.notifier);
    final filePickerService = ref.read(filePickerServiceProvider);
    final pdfService = ref.read(pdfServiceProvider);
    final docxService = ref.read(docxServiceProvider);

    notifier.state = notifier.state.copyWith(isLoading: true);

    final pickResult = await filePickerService.pickDocument();
    
    await pickResult.when(
      success: (file) async {
        final ext = filePickerService.getExtension(file);
        final fileName = filePickerService.getFileName(file);

        if (ext == 'pdf') {
          await _loadPdf(file, fileName);
        } else if (ext == 'docx') {
          await _loadDocx(file, fileName);
        } else {
          notifier.setErrorMessage('Formato não suportado');
        }
      },
      failure: (message, _) {
        if (message != 'Nenhum arquivo selecionado') {
          notifier.setErrorMessage(message);
        }
      },
    );

    notifier.state = notifier.state.copyWith(isLoading: false);
  }

  /// Load PDF file
  Future<void> _loadPdf(File file, String fileName) async {
    final notifier = ref.read(readerNotifierProvider.notifier);
    final pdfService = ref.read(pdfServiceProvider);

    final result = await pdfService.extractText(file.path);

    await result.when(
      success: (text) async {
        final cleaned = TextUtils.normalizeText(text);
        final finalText = await _translateIfNeeded(cleaned);
        await _setPagesFromText(finalText, fileName, file.path);

        if (TextUtils.looksLikeScannedPdf(cleaned)) {
          notifier.setSuccessMessage(
            'Este PDF parece escaneado. Use "OCR do PDF (escaneado)".',
          );
        }
      },
      failure: (message, _) {
        notifier.setErrorMessage(message);
      },
    );
  }

  /// Load DOCX file
  Future<void> _loadDocx(File file, String fileName) async {
    final notifier = ref.read(readerNotifierProvider.notifier);
    final docxService = ref.read(docxServiceProvider);

    final result = await docxService.extractText(file.path);

    await result.when(
      success: (text) async {
        final cleaned = TextUtils.normalizeText(text);
        final finalText = await _translateIfNeeded(cleaned);
        await _setPagesFromText(finalText, fileName, file.path);
      },
      failure: (message, _) {
        notifier.setErrorMessage(message);
      },
    );
  }

  /// Set pages from single text
  Future<void> _setPagesFromText(
    String text,
    String fileName,
    String filePath,
  ) async {
    final notifier = ref.read(readerNotifierProvider.notifier);
    final session = notifier.state.currentSession;
    if (session == null) return;

    final updatedSession = session.copyWith(
      pages: text.trim().isEmpty ? [] : [text.trim()],
      title: fileName,
      lastPageIndex: 0,
      lastChunkIndex: 0,
    );

    notifier.state = notifier.state.copyWith(
      currentSession: updatedSession,
      currentFilePath: filePath,
      currentSpeakingPage: 0,
      currentSpeakingChunk: 0,
    );

    await notifier._persistSession();
  }

  /// Capture photo and perform OCR
  Future<void> captureAndOcr({bool autoSpeak = false}) async {
    final notifier = ref.read(readerNotifierProvider.notifier);
    final filePickerService = ref.read(filePickerServiceProvider);
    final ocrService = ref.read(ocrServiceProvider);

    notifier.state = notifier.state.copyWith(isLoading: true);

    final captureResult = await filePickerService.captureImage();

    await captureResult.when(
      success: (file) async {
        final ocrResult = await ocrService.recognizeFromFile(file);

        await ocrResult.when(
          success: (text) async {
            final cleaned = TextUtils.normalizeText(text);

            if (cleaned.isEmpty) {
              notifier.setErrorMessage(
                'Não foi possível reconhecer texto. Tente com mais luz e foco.',
              );
              return;
            }

            final finalText = await _translateIfNeeded(cleaned);
            await _addOrReplacePage(finalText);

            if (autoSpeak) {
              final speakController = ref.read(speechControllerProvider.notifier);
              final pageIndex = notifier.state.currentSession!.pages.length - 1;
              await speakController.speakPage(pageIndex, fromChunk: 0);
            }
          },
          failure: (message, _) {
            notifier.setErrorMessage(message);
          },
        );
      },
      failure: (message, _) {
        if (message != 'Captura cancelada') {
          notifier.setErrorMessage(message);
        }
      },
    );

    notifier.state = notifier.state.copyWith(isLoading: false);
  }

  /// Add or replace page
  Future<void> _addOrReplacePage(String text) async {
    final notifier = ref.read(readerNotifierProvider.notifier);
    final session = notifier.state.currentSession;
    if (session == null) return;

    final pages = List<String>.from(session.pages);
    
    if (notifier.state.appendCapturedText) {
      pages.add(text);
    } else {
      pages.clear();
      pages.add(text);
    }

    final updatedSession = session.copyWith(
      pages: pages,
      title: session.title == 'Sessão nova' ? 'Fotos OCR' : session.title,
      lastPageIndex: notifier.state.appendCapturedText ? pages.length - 1 : 0,
      lastChunkIndex: 0,
    );

    notifier.state = notifier.state.copyWith(
      currentSession: updatedSession,
    );

    await notifier._persistSession();
  }

  /// Run OCR on PDF
  Future<void> runPdfOcr() async {
    final notifier = ref.read(readerNotifierProvider.notifier);
    final filePath = notifier.state.currentFilePath;

    if (filePath == null || !filePath.toLowerCase().endsWith('.pdf')) {
      notifier.setErrorMessage('Abra um PDF primeiro.');
      return;
    }

    final pdfService = ref.read(pdfServiceProvider);
    final ocrService = ref.read(ocrServiceProvider);

    notifier.state = notifier.state.copyWith(
      isOcrRunning: true,
      ocrCurrentPage: 0,
      ocrTotalPages: 0,
    );

    // Get page count
    final pageCountResult = await pdfService.getPageCount(filePath);
    final totalPages = pageCountResult.dataOrNull ?? 0;

    if (totalPages == 0) {
      notifier.state = notifier.state.copyWith(isOcrRunning: false);
      notifier.setErrorMessage('Não foi possível obter páginas do PDF');
      return;
    }

    notifier.state = notifier.state.copyWith(ocrTotalPages: totalPages);

    final pages = <String>[];

    for (int i = 1; i <= totalPages; i++) {
      if (!notifier.state.isOcrRunning) break;

      notifier.state = notifier.state.copyWith(ocrCurrentPage: i);

      final renderResult = await pdfService.renderPage(filePath, i);
      
      await renderResult.when(
        success: (bytes) async {
          final ocrResult = await ocrService.recognizeFromBytes(bytes);
          
          ocrResult.when(
            success: (text) {
              final cleaned = TextUtils.normalizeText(text);
              pages.add(
                cleaned.isEmpty
                    ? '[Sem texto reconhecido nesta página]'
                    : cleaned,
              );
            },
            failure: (message, _) {
              appLogger.w('OCR failed for page $i: $message');
              pages.add('[Erro no OCR desta página]');
            },
          );
        },
        failure: (message, _) {
          appLogger.w('Render failed for page $i: $message');
          pages.add('[Erro ao renderizar esta página]');
        },
      );
    }

    // Translate pages if needed
    if (notifier.state.ttsSettings.enableTranslation && pages.isNotEmpty) {
      final translationService = ref.read(translationServiceProvider);
      final translateResult = await translationService.translateBatch(
        texts: pages,
        from: notifier.state.ttsSettings.sourceLanguage,
        to: notifier.state.ttsSettings.targetLanguage,
      );
      
      translateResult.when(
        success: (translatedPages) {
          pages.clear();
          pages.addAll(translatedPages);
        },
        failure: (message, _) {
          appLogger.w('Translation failed: $message');
          notifier.setSuccessMessage('OCR concluído. Tradução falhou: $message');
        },
      );
    }

    // Update session
    final session = notifier.state.currentSession;
    if (session != null) {
      final fileName = filePath.split(Platform.pathSeparator).last;
      final updatedSession = session.copyWith(
        pages: pages,
        title: fileName,
        lastPageIndex: 0,
        lastChunkIndex: 0,
      );

      notifier.state = notifier.state.copyWith(
        currentSession: updatedSession,
        currentSpeakingPage: 0,
        currentSpeakingChunk: 0,
        isOcrRunning: false,
      );

      await notifier._persistSession();

      if (pages.isEmpty) {
        notifier.setErrorMessage('OCR concluído, mas não gerou páginas.');
      } else {
        notifier.setSuccessMessage(
          'OCR do PDF concluído. Páginas: ${pages.length}.',
        );
      }
    }
  }

  /// Cancel PDF OCR
  void cancelPdfOcr() {
    final notifier = ref.read(readerNotifierProvider.notifier);
    notifier.state = notifier.state.copyWith(isOcrRunning: false);
    notifier.setSuccessMessage('OCR do PDF cancelado.');
  }

  /// Delete page
  Future<void> deletePage(int pageIndex) async {
    final notifier = ref.read(readerNotifierProvider.notifier);
    final session = notifier.state.currentSession;
    if (session == null) return;

    final pages = List<String>.from(session.pages);
    if (pageIndex < 0 || pageIndex >= pages.length) return;

    pages.removeAt(pageIndex);

    var lastPageIndex = session.lastPageIndex;
    var lastChunkIndex = session.lastChunkIndex;

    if (pages.isEmpty) {
      lastPageIndex = 0;
      lastChunkIndex = 0;
    } else if (lastPageIndex >= pages.length) {
      lastPageIndex = pages.length - 1;
      lastChunkIndex = 0;
    }

    final updatedSession = session.copyWith(
      pages: pages,
      lastPageIndex: lastPageIndex,
      lastChunkIndex: lastChunkIndex,
    );

    notifier.state = notifier.state.copyWith(
      currentSession: updatedSession,
    );

    await notifier._persistSession();
  }

  /// Translate text if translation is enabled
  Future<String> _translateIfNeeded(String text) async {
    final notifier = ref.read(readerNotifierProvider.notifier);
    final settings = notifier.state.ttsSettings;

    if (!settings.enableTranslation || text.trim().isEmpty) {
      return text;
    }

    final translationService = ref.read(translationServiceProvider);
    
    final result = await translationService.translate(
      text: text,
      from: settings.sourceLanguage,
      to: settings.targetLanguage,
    );

    return result.when(
      success: (translated) {
        notifier.setSuccessMessage(
          'Texto traduzido de ${settings.sourceLanguage} para ${settings.targetLanguage}',
        );
        return translated;
      },
      failure: (message, _) {
        appLogger.w('Translation failed: $message');
        notifier.setErrorMessage('Falha na tradução: $message');
        return text; // Return original text on failure
      },
    );
  }

  /// Set resume point
  Future<void> setResumePoint(int pageIndex) async {
    final notifier = ref.read(readerNotifierProvider.notifier);
    final session = notifier.state.currentSession;
    if (session == null) return;

    final updatedSession = session.copyWith(
      lastPageIndex: pageIndex,
      lastChunkIndex: 0,
    );

    notifier.state = notifier.state.copyWith(
      currentSession: updatedSession,
    );

    await notifier._persistSession();
    notifier.setSuccessMessage('Ponto de retomada movido para Página ${pageIndex + 1}.');
  }
}
