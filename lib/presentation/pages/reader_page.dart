import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../providers/reader_state.dart';
import '../providers/document_controller.dart';
import '../providers/speech_controller.dart';
import '../providers/search_controller.dart';
import '../widgets/loading_overlay.dart';
import '../widgets/page_list_item.dart';
import '../widgets/tts_controls.dart';
import '../widgets/search_bar.dart' as app_search;
import '../widgets/history_sheet.dart';
import '../widgets/translation_controls.dart';
import '../../data/models/tts_settings.dart';

/// Main reader page
class ReaderPage extends ConsumerStatefulWidget {
  const ReaderPage({super.key});

  @override
  ConsumerState<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends ConsumerState<ReaderPage> {
  final _titleController = TextEditingController();
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(readerNotifierProvider);
    final searchState = ref.watch(searchControllerProvider);
    
    // Update title controller when session changes
    if (_titleController.text != state.sessionTitle) {
      _titleController.text = state.sessionTitle;
    }

    // Show messages
    ref.listen<ReaderState>(readerNotifierProvider, (previous, next) {
      if (next.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.errorMessage!),
            backgroundColor: Colors.red,
          ),
        );
        ref.read(readerNotifierProvider.notifier).clearMessages();
      }
      
      if (next.successMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(next.successMessage!)),
        );
        ref.read(readerNotifierProvider.notifier).clearMessages();
      }
    });

    final fileLabel = state.currentFilePath?.split('\\').last ?? 'Nenhum arquivo';
    final hasPdf = state.currentFilePath != null &&
        state.currentFilePath!.toLowerCase().endsWith('.pdf');

    final visibleIndices = ref
        .read(searchControllerProvider.notifier)
        .getVisiblePages();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Leitor & Narrador (Android)'),
        actions: [
          IconButton(
            tooltip: 'Histórico',
            onPressed: () => _showHistorySheet(context),
            icon: const Icon(Icons.history),
          ),
          IconButton(
            tooltip: 'Nova sessão',
            onPressed: () {
              ref.read(readerNotifierProvider.notifier).createNewSession();
              _searchController.clear();
              ref.read(searchControllerProvider.notifier).clear();
            },
            icon: const Icon(Icons.note_add_outlined),
          ),
        ],
      ),
      body: LoadingOverlay(
        isLoading: state.isLoading,
        message: state.isOcrRunning
            ? 'OCR do PDF: página ${state.ocrCurrentPage} de ${state.ocrTotalPages}'
            : null,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Arquivo: $fileLabel'),
              const SizedBox(height: 8),

              // Session title
              TextField(
                decoration: const InputDecoration(
                  labelText: 'Título da sessão (histórico)',
                  border: OutlineInputBorder(),
                ),
                controller: _titleController,
                onChanged: (v) {
                  ref
                      .read(readerNotifierProvider.notifier)
                      .updateSessionTitle(v);
                },
              ),

              const SizedBox(height: 12),

              // Action buttons
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  ElevatedButton.icon(
                    onPressed: state.isLoading
                        ? null
                        : () => ref
                            .read(documentControllerProvider.notifier)
                            .pickDocument(),
                    icon: const Icon(Icons.upload_file),
                    label: const Text('Abrir PDF/DOCX'),
                  ),
                  ElevatedButton.icon(
                    onPressed: state.isLoading
                        ? null
                        : () => ref
                            .read(documentControllerProvider.notifier)
                            .captureAndOcr(autoSpeak: false),
                    icon: const Icon(Icons.photo_camera),
                    label: const Text('Fotografar (OCR)'),
                  ),
                  ElevatedButton.icon(
                    onPressed: state.isLoading
                        ? null
                        : () => ref
                            .read(documentControllerProvider.notifier)
                            .captureAndOcr(autoSpeak: true),
                    icon: const Icon(Icons.record_voice_over),
                    label: const Text('Fotografar e narrar'),
                  ),
                  ElevatedButton.icon(
                    onPressed: (state.isLoading || !hasPdf || state.isOcrRunning)
                        ? null
                        : () => ref
                            .read(documentControllerProvider.notifier)
                            .runPdfOcr(),
                    icon: const Icon(Icons.document_scanner),
                    label: const Text('OCR do PDF (escaneado)'),
                  ),
                  OutlinedButton.icon(
                    onPressed: state.isOcrRunning
                        ? () => ref
                            .read(documentControllerProvider.notifier)
                            .cancelPdfOcr()
                        : null,
                    icon: const Icon(Icons.cancel),
                    label: const Text('Cancelar OCR PDF'),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Append switch
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Anexar páginas fotografadas ao texto atual'),
                value: state.appendCapturedText,
                onChanged: (v) => ref
                    .read(readerNotifierProvider.notifier)
                    .setAppendCapturedText(v),
              ),

              // Search bar
              const SizedBox(height: 8),
              app_search.SearchBar(
                controller: _searchController,
                query: searchState.query,
                hitCount: searchState.hitCount,
                hasQuery: searchState.hasQuery,
                onClear: () {
                  _searchController.clear();
                  ref.read(searchControllerProvider.notifier).clear();
                },
                onChanged: (v) {
                  ref.read(searchControllerProvider.notifier).updateQuery(v);
                },
                onPrevious: () {
                  ref.read(searchControllerProvider.notifier).previousHit();
                },
                onNext: () {
                  ref.read(searchControllerProvider.notifier).nextHit();
                },
                onSpeakResult: searchState.hasHits
                    ? () async {
                        final pageIndex = ref
                            .read(searchControllerProvider.notifier)
                            .currentHitPage;
                        if (pageIndex != null) {
                          await ref
                              .read(speechControllerProvider.notifier)
                              .speakPage(pageIndex, fromChunk: 0);
                        }
                      }
                    : null,
              ),

              const SizedBox(height: 8),

              // Translation controls
              TranslationControls(
                enableTranslation: state.ttsSettings.enableTranslation,
                sourceLanguage: state.ttsSettings.sourceLanguage,
                targetLanguage: state.ttsSettings.targetLanguage,
                onEnableChanged: (value) {
                  final settings = state.ttsSettings.copyWith(
                    enableTranslation: value,
                  );
                  ref
                      .read(readerNotifierProvider.notifier)
                      .updateTtsSettings(settings);
                },
                onSourceLanguageChanged: (value) {
                  final settings = state.ttsSettings.copyWith(
                    sourceLanguage: value,
                  );
                  ref
                      .read(readerNotifierProvider.notifier)
                      .updateTtsSettings(settings);
                },
                onTargetLanguageChanged: (value) {
                  final settings = state.ttsSettings.copyWith(
                    targetLanguage: value,
                  );
                  ref
                      .read(readerNotifierProvider.notifier)
                      .updateTtsSettings(settings);
                },
              ),

              const SizedBox(height: 8),

              // TTS controls
              TtsControls(
                speechRate: state.ttsSettings.speechRate,
                pitch: state.ttsSettings.pitch,
                minSpeechRate: AppConstants.minSpeechRate,
                maxSpeechRate: AppConstants.maxSpeechRate,
                minPitch: AppConstants.minPitch,
                maxPitch: AppConstants.maxPitch,
                onSpeechRateChanged: (v) {
                  final settings = state.ttsSettings.copyWith(speechRate: v);
                  ref
                      .read(readerNotifierProvider.notifier)
                      .updateTtsSettings(settings);
                },
                onPitchChanged: (v) {
                  final settings = state.ttsSettings.copyWith(pitch: v);
                  ref
                      .read(readerNotifierProvider.notifier)
                      .updateTtsSettings(settings);
                },
              ),

              const SizedBox(height: 8),

              // Speak controls
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  ElevatedButton.icon(
                    onPressed: (state.isLoading || !state.hasContent)
                        ? null
                        : () => ref
                            .read(speechControllerProvider.notifier)
                            .speakAll(resume: false),
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Narrar tudo (do início)'),
                  ),
                  ElevatedButton.icon(
                    onPressed: (state.isLoading || !state.hasContent)
                        ? null
                        : () => ref
                            .read(speechControllerProvider.notifier)
                            .speakAll(resume: true),
                    icon: const Icon(Icons.play_circle_outline),
                    label: const Text('Continuar do ponto'),
                  ),
                  OutlinedButton.icon(
                    onPressed: state.isSpeaking
                        ? () => ref
                            .read(speechControllerProvider.notifier)
                            .stop()
                        : null,
                    icon: const Icon(Icons.stop),
                    label: const Text('Parar'),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Pages list
              Expanded(
                child: !state.hasContent
                    ? const Center(
                        child: Text(
                          'Sem conteúdo ainda (abra um arquivo ou use OCR).',
                        ),
                      )
                    : Column(
                        children: [
                          Row(
                            children: [
                              Text(
                                'Páginas visíveis: ${visibleIndices.length} / ${state.pageCount}',
                              ),
                              const Spacer(),
                              Text(
                                'Retomar: pág ${state.currentSession!.lastPageIndex + 1}, '
                                'bloco ${state.currentSession!.lastChunkIndex + 1}',
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Expanded(
                            child: ListView.separated(
                              itemCount: visibleIndices.length,
                              separatorBuilder: (_, __) =>
                                  const Divider(height: 1),
                              itemBuilder: (ctx, i) {
                                final pageIndex = visibleIndices[i];
                                final pageText =
                                    state.currentSession!.pages[pageIndex];

                                return PageListItem(
                                  pageIndex: pageIndex,
                                  pageText: pageText,
                                  onTap: () async {
                                    await ref
                                        .read(speechControllerProvider.notifier)
                                        .speakPage(pageIndex, fromChunk: 0);
                                  },
                                  onDelete: () async {
                                    await ref
                                        .read(documentControllerProvider.notifier)
                                        .deletePage(pageIndex);
                                  },
                                  onSetResumePoint: () async {
                                    await ref
                                        .read(documentControllerProvider.notifier)
                                        .setResumePoint(pageIndex);
                                  },
                                );
                              },
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showHistorySheet(BuildContext context) {
    final history = ref.read(readerNotifierProvider).history;

    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (ctx) {
        return HistorySheet(
          history: history,
          onSessionTap: (session) {
            ref.read(readerNotifierProvider.notifier).loadSession(session);
            _searchController.clear();
            ref.read(searchControllerProvider.notifier).clear();
            Navigator.pop(ctx);
          },
          onDelete: (sessionId) async {
            await ref
                .read(readerNotifierProvider.notifier)
                .deleteSession(sessionId);
            if (context.mounted) Navigator.pop(ctx);
          },
        );
      },
    );
  }
}
