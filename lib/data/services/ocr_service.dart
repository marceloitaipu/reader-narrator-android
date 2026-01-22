import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:path_provider/path_provider.dart';
import '../../core/errors/app_exception.dart';
import '../../core/errors/result.dart';
import '../../core/utils/logger.dart';

/// Service for OCR operations
class OcrService {
  final TextRecognizer _recognizer = TextRecognizer(
    script: TextRecognitionScript.latin,
  );

  /// Recognize text from image file
  Future<Result<String>> recognizeFromFile(File imageFile) async {
    try {
      appLogger.d('Starting OCR on file: ${imageFile.path}');
      
      final inputImage = InputImage.fromFile(imageFile);
      final result = await _recognizer.processImage(inputImage);
      
      appLogger.i('OCR completed successfully, extracted ${result.text.length} characters');
      return Result.success(result.text);
    } catch (e, stackTrace) {
      appLogger.e('OCR failed', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha no reconhecimento de texto',
        OcrException('OCR processing failed', e),
      );
    }
  }

  /// Recognize text from image bytes (used for PDF pages)
  Future<Result<String>> recognizeFromBytes(Uint8List bytes) async {
    try {
      // Create temporary file for ML Kit
      final dir = await getTemporaryDirectory();
      final file = File(
        '${dir.path}/ocr_${DateTime.now().microsecondsSinceEpoch}.png',
      );
      await file.writeAsBytes(bytes, flush: true);

      final result = await recognizeFromFile(file);

      // Cleanup
      try {
        await file.delete();
      } catch (e) {
        appLogger.w('Failed to delete temp OCR file: $e');
      }

      return result;
    } catch (e, stackTrace) {
      appLogger.e('OCR from bytes failed', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha no reconhecimento de texto',
        OcrException('OCR from bytes failed', e),
      );
    }
  }

  /// Recognize text from bytes in isolate for better performance
  Future<Result<String>> recognizeFromBytesIsolate(Uint8List bytes) async {
    try {
      final text = await compute(_recognizeInIsolate, bytes);
      return Result.success(text);
    } catch (e, stackTrace) {
      appLogger.e('OCR isolate failed', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha no reconhecimento de texto',
        OcrException('OCR isolate failed', e),
      );
    }
  }

  /// Dispose resources
  void dispose() {
    _recognizer.close();
  }
}

/// OCR processing in isolate
Future<String> _recognizeInIsolate(Uint8List bytes) async {
  final dir = await getTemporaryDirectory();
  final file = File(
    '${dir.path}/ocr_isolate_${DateTime.now().microsecondsSinceEpoch}.png',
  );
  await file.writeAsBytes(bytes, flush: true);

  final inputImage = InputImage.fromFile(file);
  final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
  
  try {
    final result = await recognizer.processImage(inputImage);
    return result.text;
  } finally {
    await recognizer.close();
    try {
      await file.delete();
    } catch (_) {}
  }
}
