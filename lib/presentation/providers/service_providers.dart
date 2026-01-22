import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/services/pdf_service.dart';
import '../../data/services/docx_service.dart';
import '../../data/services/ocr_service.dart';
import '../../data/services/tts_service.dart';
import '../../data/services/storage_service.dart';
import '../../data/services/file_picker_service.dart';
import '../../data/services/translation_service.dart';

part 'service_providers.g.dart';

/// PDF Service provider
@riverpod
PdfService pdfService(PdfServiceRef ref) {
  return PdfService();
}

/// DOCX Service provider
@riverpod
DocxService docxService(DocxServiceRef ref) {
  return DocxService();
}

/// OCR Service provider
@riverpod
OcrService ocrService(OcrServiceRef ref) {
  final service = OcrService();
  ref.onDispose(() => service.dispose());
  return service;
}

/// TTS Service provider
@riverpod
TtsService ttsService(TtsServiceRef ref) {
  final service = TtsService();
  ref.onDispose(() => service.dispose());
  return service;
}

/// Storage Service provider
@riverpod
StorageService storageService(StorageServiceRef ref) {
  return StorageService();
}

/// File Picker Service provider
@riverpod
FilePickerService filePickerService(FilePickerServiceRef ref) {
  return FilePickerService();
}

/// Translation Service provider
@riverpod
TranslationService translationService(TranslationServiceRef ref) {
  return TranslationService();
}
