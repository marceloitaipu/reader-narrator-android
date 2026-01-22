// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get appTitle => 'Leitor & Narrador';

  @override
  String get newSession => 'Nova sessão';

  @override
  String get history => 'Histórico';

  @override
  String get openFile => 'Abrir PDF/DOCX';

  @override
  String get capturePhoto => 'Fotografar (OCR)';

  @override
  String get captureAndSpeak => 'Fotografar e narrar';

  @override
  String get ocrPdf => 'OCR do PDF (escaneado)';

  @override
  String get cancelOcr => 'Cancelar OCR PDF';

  @override
  String currentFile(Object fileName) {
    return 'Arquivo: $fileName';
  }

  @override
  String get sessionTitle => 'Título da sessão (histórico)';

  @override
  String get appendCapturedText => 'Anexar páginas fotografadas ao texto atual';

  @override
  String get searchPages => 'Buscar nas páginas';

  @override
  String get searchHint => 'Ex.: \"capítulo\", \"dosagem\"...';

  @override
  String get searchDisabled => 'Busca: desativada';

  @override
  String searchResults(Object count) {
    return 'Resultados: $count';
  }

  @override
  String get speakResult => 'Narrar resultado';

  @override
  String get previous => 'Anterior';

  @override
  String get next => 'Próximo';

  @override
  String get speechRate => 'Velocidade';

  @override
  String get pitch => 'Tom';

  @override
  String get speakAll => 'Narrar tudo (do início)';

  @override
  String get continueReading => 'Continuar do ponto';

  @override
  String get stop => 'Parar';

  @override
  String visiblePages(Object total, Object visible) {
    return 'Páginas visíveis: $visible / $total';
  }

  @override
  String resumePoint(Object chunk, Object page) {
    return 'Retomar: pág $page, bloco $chunk';
  }

  @override
  String page(Object number) {
    return 'Página $number';
  }

  @override
  String get deletePage => 'Excluir página';

  @override
  String get resumeFromHere => 'Retomar a partir daqui';

  @override
  String get emptyContent => 'Sem conteúdo ainda (abra um arquivo ou use OCR).';

  @override
  String get emptyHistory =>
      'Histórico vazio. Abra um arquivo ou faça OCR para salvar.';

  @override
  String ocrProgress(Object current, Object total) {
    return 'OCR do PDF: página $current de $total';
  }

  @override
  String get noFile => 'Nenhum arquivo';

  @override
  String get translationTitle => 'Tradução Automática';

  @override
  String get sourceLanguage => 'Idioma de origem:';

  @override
  String get targetLanguage => 'Traduzir para:';

  @override
  String get translationInfo =>
      'O texto será traduzido automaticamente ao abrir arquivos ou fotografar páginas';

  @override
  String translatedSuccess(Object from, Object to) {
    return 'Texto traduzido de $from para $to';
  }

  @override
  String translationFailed(Object error) {
    return 'Falha na tradução: $error';
  }
}

/// The translations for Portuguese, as used in Brazil (`pt_BR`).
class AppLocalizationsPtBr extends AppLocalizationsPt {
  AppLocalizationsPtBr() : super('pt_BR');

  @override
  String get appTitle => 'Leitor & Narrador';

  @override
  String get newSession => 'Nova sessão';

  @override
  String get history => 'Histórico';

  @override
  String get openFile => 'Abrir PDF/DOCX';

  @override
  String get capturePhoto => 'Fotografar (OCR)';

  @override
  String get captureAndSpeak => 'Fotografar e narrar';

  @override
  String get ocrPdf => 'OCR do PDF (escaneado)';

  @override
  String get cancelOcr => 'Cancelar OCR PDF';

  @override
  String currentFile(Object fileName) {
    return 'Arquivo: $fileName';
  }

  @override
  String get sessionTitle => 'Título da sessão (histórico)';

  @override
  String get appendCapturedText => 'Anexar páginas fotografadas ao texto atual';

  @override
  String get searchPages => 'Buscar nas páginas';

  @override
  String get searchHint => 'Ex.: \"capítulo\", \"dosagem\"...';

  @override
  String get searchDisabled => 'Busca: desativada';

  @override
  String searchResults(Object count) {
    return 'Resultados: $count';
  }

  @override
  String get speakResult => 'Narrar resultado';

  @override
  String get previous => 'Anterior';

  @override
  String get next => 'Próximo';

  @override
  String get speechRate => 'Velocidade';

  @override
  String get pitch => 'Tom';

  @override
  String get speakAll => 'Narrar tudo (do início)';

  @override
  String get continueReading => 'Continuar do ponto';

  @override
  String get stop => 'Parar';

  @override
  String visiblePages(Object total, Object visible) {
    return 'Páginas visíveis: $visible / $total';
  }

  @override
  String resumePoint(Object chunk, Object page) {
    return 'Retomar: pág $page, bloco $chunk';
  }

  @override
  String page(Object number) {
    return 'Página $number';
  }

  @override
  String get deletePage => 'Excluir página';

  @override
  String get resumeFromHere => 'Retomar a partir daqui';

  @override
  String get emptyContent => 'Sem conteúdo ainda (abra um arquivo ou use OCR).';

  @override
  String get emptyHistory =>
      'Histórico vazio. Abra um arquivo ou faça OCR para salvar.';

  @override
  String ocrProgress(Object current, Object total) {
    return 'OCR do PDF: página $current de $total';
  }

  @override
  String get noFile => 'Nenhum arquivo';

  @override
  String get translationTitle => 'Tradução Automática';

  @override
  String get sourceLanguage => 'Idioma de origem:';

  @override
  String get targetLanguage => 'Traduzir para:';

  @override
  String get translationInfo =>
      'O texto será traduzido automaticamente ao abrir arquivos ou fotografar páginas';

  @override
  String translatedSuccess(Object from, Object to) {
    return 'Texto traduzido de $from para $to';
  }

  @override
  String translationFailed(Object error) {
    return 'Falha na tradução: $error';
  }
}
