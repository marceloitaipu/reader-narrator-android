// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Reader & Narrator';

  @override
  String get newSession => 'New session';

  @override
  String get history => 'History';

  @override
  String get openFile => 'Open PDF/DOCX';

  @override
  String get capturePhoto => 'Capture (OCR)';

  @override
  String get captureAndSpeak => 'Capture and speak';

  @override
  String get ocrPdf => 'OCR PDF (scanned)';

  @override
  String get cancelOcr => 'Cancel PDF OCR';

  @override
  String currentFile(Object fileName) {
    return 'File: $fileName';
  }

  @override
  String get sessionTitle => 'Session title (history)';

  @override
  String get appendCapturedText => 'Append captured pages to current text';

  @override
  String get searchPages => 'Search in pages';

  @override
  String get searchHint => 'E.g.: \"chapter\", \"dosage\"...';

  @override
  String get searchDisabled => 'Search: disabled';

  @override
  String searchResults(Object count) {
    return 'Results: $count';
  }

  @override
  String get speakResult => 'Speak result';

  @override
  String get previous => 'Previous';

  @override
  String get next => 'Next';

  @override
  String get speechRate => 'Speed';

  @override
  String get pitch => 'Pitch';

  @override
  String get speakAll => 'Speak all (from start)';

  @override
  String get continueReading => 'Continue from point';

  @override
  String get stop => 'Stop';

  @override
  String visiblePages(Object total, Object visible) {
    return 'Visible pages: $visible / $total';
  }

  @override
  String resumePoint(Object chunk, Object page) {
    return 'Resume: page $page, chunk $chunk';
  }

  @override
  String page(Object number) {
    return 'Page $number';
  }

  @override
  String get deletePage => 'Delete page';

  @override
  String get resumeFromHere => 'Resume from here';

  @override
  String get emptyContent => 'No content yet (open a file or use OCR).';

  @override
  String get emptyHistory =>
      'Empty history. Open a file or perform OCR to save.';

  @override
  String ocrProgress(Object current, Object total) {
    return 'PDF OCR: page $current of $total';
  }

  @override
  String get noFile => 'No file';

  @override
  String get translationTitle => 'Automatic Translation';

  @override
  String get sourceLanguage => 'Source language:';

  @override
  String get targetLanguage => 'Translate to:';

  @override
  String get translationInfo =>
      'Text will be automatically translated when opening files or photographing pages';

  @override
  String translatedSuccess(Object from, Object to) {
    return 'Text translated from $from to $to';
  }

  @override
  String translationFailed(Object error) {
    return 'Translation failed: $error';
  }
}
