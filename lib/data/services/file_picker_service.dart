import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/constants/app_constants.dart';
import '../../core/errors/app_exception.dart';
import '../../core/errors/result.dart';
import '../../core/utils/logger.dart';

/// Service for file picking operations
class FilePickerService {
  final ImagePicker _imagePicker = ImagePicker();

  /// Pick a document file (PDF or DOCX)
  Future<Result<File>> pickDocument() async {
    try {
      appLogger.d('Opening document picker');
      
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf', 'docx'],
        withData: false,
      );

      if (result == null || result.files.single.path == null) {
        appLogger.i('User cancelled document picker');
        return const Result.failure('Nenhum arquivo selecionado');
      }

      final file = File(result.files.single.path!);
      appLogger.i('Document picked: ${file.path}');
      
      return Result.success(file);
    } catch (e, stackTrace) {
      appLogger.e('Document picker failed', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao selecionar arquivo',
        FilePickerException('File picker failed', e),
      );
    }
  }

  /// Capture image from camera
  Future<Result<File>> captureImage() async {
    try {
      appLogger.d('Opening camera');
      
      final photo = await _imagePicker.pickImage(
        source: ImageSource.camera,
        imageQuality: AppConstants.imageQuality,
      );

      if (photo == null) {
        appLogger.i('User cancelled camera');
        return const Result.failure('Captura cancelada');
      }

      final file = File(photo.path);
      appLogger.i('Image captured: ${file.path}');
      
      return Result.success(file);
    } catch (e, stackTrace) {
      appLogger.e('Camera capture failed', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao capturar imagem',
        FilePickerException('Camera capture failed', e),
      );
    }
  }

  /// Get file extension
  String getExtension(File file) {
    return file.path.toLowerCase().split('.').last;
  }

  /// Get file name
  String getFileName(File file) {
    return file.path.split(Platform.pathSeparator).last;
  }
}
