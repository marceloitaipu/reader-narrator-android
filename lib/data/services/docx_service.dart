import 'dart:convert';
import 'dart:io';
import 'package:archive/archive.dart';
import 'package:xml/xml.dart';
import '../../core/errors/app_exception.dart';
import '../../core/errors/result.dart';
import '../../core/utils/logger.dart';

/// Service for DOCX operations
class DocxService {
  /// Extract text from DOCX
  Future<Result<String>> extractText(String path) async {
    try {
      appLogger.d('Extracting text from DOCX: $path');
      
      final bytes = await File(path).readAsBytes();
      final archive = ZipDecoder().decodeBytes(bytes);

      final file = archive.files.firstWhere(
        (f) => f.name == 'word/document.xml',
        orElse: () => throw DocxException('Invalid DOCX: word/document.xml not found'),
      );

      final xmlString = utf8.decode(file.content as List<int>);
      final document = XmlDocument.parse(xmlString);

      final texts = document
          .findAllElements('w:t')
          .map((e) => e.innerText)
          .toList();
      
      final extractedText = texts.join(' ');
      appLogger.i('Successfully extracted text from DOCX');
      
      return Result.success(extractedText);
    } catch (e, stackTrace) {
      appLogger.e('Failed to extract DOCX text', error: e, stackTrace: stackTrace);
      
      if (e is DocxException) {
        return Result.failure(e.message, e);
      }
      
      return Result.failure(
        'Falha ao extrair texto do DOCX',
        DocxException('DOCX extraction failed', e),
      );
    }
  }
}
