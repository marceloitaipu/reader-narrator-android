import 'package:flutter_test/flutter_test.dart';
import 'package:reader_narrator_android/core/utils/text_utils.dart';

void main() {
  group('TextUtils', () {
    test('normalizeText removes null characters and extra whitespace', () {
      const input = 'Hello\u0000  world\n\n\n\ntest';
      final result = TextUtils.normalizeText(input);
      
      expect(result, 'Hello world\n\ntest');
    });

    test('looksLikeScannedPdf returns true for empty text', () {
      expect(TextUtils.looksLikeScannedPdf(''), true);
    });

    test('looksLikeScannedPdf returns true for very short text', () {
      expect(TextUtils.looksLikeScannedPdf('Short'), true);
    });

    test('looksLikeScannedPdf returns false for longer text', () {
      const longText = 'This is a much longer text that should not be '
          'considered as scanned PDF because it has enough content';
      expect(TextUtils.looksLikeScannedPdf(longText), false);
    });

    test('chunkText splits text into chunks', () {
      const text = 'This is a test. Another sentence. And one more.';
      final chunks = TextUtils.chunkText(text, maxLen: 20);
      
      expect(chunks.length, greaterThan(1));
      expect(chunks.every((chunk) => chunk.length <= 30), true);
    });

    test('getPreview returns full text if shorter than maxLength', () {
      const text = 'Short text';
      final preview = TextUtils.getPreview(text, maxLength: 50);
      
      expect(preview, text);
    });

    test('getPreview truncates long text', () {
      const text = 'This is a very long text that should be truncated';
      final preview = TextUtils.getPreview(text, maxLength: 20);
      
      expect(preview, 'This is a very long ...');
      expect(preview.length, 23);
    });
  });
}
