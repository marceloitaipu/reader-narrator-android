/// Base exception for the app
abstract class AppException implements Exception {
  final String message;
  final dynamic originalError;

  const AppException(this.message, [this.originalError]);

  @override
  String toString() => message;
}

/// PDF processing exceptions
class PdfException extends AppException {
  const PdfException(super.message, [super.originalError]);
}

/// DOCX processing exceptions
class DocxException extends AppException {
  const DocxException(super.message, [super.originalError]);
}

/// OCR processing exceptions
class OcrException extends AppException {
  const OcrException(super.message, [super.originalError]);
}

/// TTS exceptions
class TtsException extends AppException {
  const TtsException(super.message, [super.originalError]);
}

/// Storage exceptions
class StorageException extends AppException {
  const StorageException(super.message, [super.originalError]);
}

/// File picker exceptions
class FilePickerException extends AppException {
  const FilePickerException(super.message, [super.originalError]);
}
