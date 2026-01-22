import '../constants/app_constants.dart';

/// Text processing utilities
class TextUtils {
  TextUtils._();

  /// Normalize text by removing null characters and excessive whitespace
  static String normalizeText(String input) {
    var text = input.replaceAll('\u0000', ' ');
    text = text.replaceAll(RegExp(r'[ \t]+'), ' ');
    text = text.replaceAll(RegExp(r'\n{3,}'), '\n\n');
    return text.trim();
  }

  /// Check if text looks like it came from a scanned PDF
  static bool looksLikeScannedPdf(String text) {
    final trimmed = text.trim();
    if (trimmed.isEmpty) return true;
    if (trimmed.length < AppConstants.minTextLengthForScannedPdf) return true;
    return false;
  }

  /// Split text into chunks for TTS
  static List<String> chunkText(
    String text, {
    int maxLen = AppConstants.maxChunkLength,
  }) {
    final chunks = <String>[];
    var start = 0;

    while (start < text.length) {
      var end = start + maxLen;
      if (end > text.length) end = text.length;

      final slice = text.substring(start, end);
      final cut = slice.lastIndexOf(RegExp(r'[.!?]\s'));
      
      if (cut > AppConstants.minChunkCut && end < text.length) {
        end = start + cut + 1;
      }

      chunks.add(text.substring(start, end));
      start = end;
    }
    
    return chunks;
  }

  /// Get preview of text
  static String getPreview(String text, {int maxLength = AppConstants.textPreviewLength}) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }
}
