import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:pdf_render/pdf_render.dart' as pdf_render;
import 'package:syncfusion_flutter_pdf/pdf.dart' as sf_pdf;
import '../../core/constants/app_constants.dart';
import '../../core/errors/app_exception.dart';
import '../../core/errors/result.dart';
import '../../core/utils/logger.dart';

/// Service for PDF operations
class PdfService {
  /// Extract text from PDF
  Future<Result<String>> extractText(String path) async {
    try {
      appLogger.d('Extracting text from PDF: $path');
      
      final bytes = await File(path).readAsBytes();
      final doc = sf_pdf.PdfDocument(inputBytes: bytes);
      final extractor = sf_pdf.PdfTextExtractor(doc);
      final text = extractor.extractText();
      doc.dispose();
      
      appLogger.i('Successfully extracted text from PDF');
      return Result.success(text);
    } catch (e, stackTrace) {
      appLogger.e('Failed to extract PDF text', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao extrair texto do PDF',
        PdfException('PDF extraction failed', e),
      );
    }
  }

  /// Get page count of PDF
  Future<Result<int>> getPageCount(String path) async {
    try {
      final pdf = await pdf_render.PdfDocument.openFile(path);
      final count = pdf.pageCount;
      await pdf.dispose();
      return Result.success(count);
    } catch (e, stackTrace) {
      appLogger.e('Failed to get PDF page count', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao obter número de páginas',
        PdfException('Page count failed', e),
      );
    }
  }

  /// Render PDF page to image bytes
  Future<Result<Uint8List>> renderPage(String path, int pageNumber) async {
    try {
      appLogger.d('Rendering PDF page $pageNumber from: $path');
      
      final pdf = await pdf_render.PdfDocument.openFile(path);
      final page = await pdf.getPage(pageNumber);
      
      final pageImage = await page.render(
        width: (page.width * AppConstants.pdfRenderScale).toInt(),
        height: (page.height * AppConstants.pdfRenderScale).toInt(),
      );
      
      await pdf.dispose();
      
      final image = await pageImage.createImageIfNotAvailable();
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      final imageBytes = byteData!.buffer.asUint8List();
      
      appLogger.i('Successfully rendered PDF page $pageNumber');
      return Result.success(imageBytes);
    } catch (e, stackTrace) {
      appLogger.e('Failed to render PDF page', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao renderizar página do PDF',
        PdfException('Page render failed', e),
      );
    }
  }
}
