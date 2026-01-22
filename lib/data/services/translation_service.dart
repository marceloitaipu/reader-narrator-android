import 'package:translator/translator.dart';
import '../../core/errors/app_exception.dart';
import '../../core/errors/result.dart';
import '../../core/utils/logger.dart';

/// Service for translation operations
class TranslationService {
  final GoogleTranslator _translator = GoogleTranslator();

  /// Translate text from source language to target language
  Future<Result<String>> translate({
    required String text,
    required String from,
    required String to,
  }) async {
    try {
      if (text.trim().isEmpty) {
        return const Result.failure('Texto vazio para traduzir');
      }

      appLogger.d('Translating from $from to $to');

      final translation = await _translator.translate(
        text,
        from: from,
        to: to,
      );

      appLogger.i('Translation completed successfully');
      return Result.success(translation.text);
    } catch (e, stackTrace) {
      appLogger.e('Translation failed', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao traduzir texto',
        TranslationException('Translation failed', e),
      );
    }
  }

  /// Translate multiple texts in batch
  Future<Result<List<String>>> translateBatch({
    required List<String> texts,
    required String from,
    required String to,
  }) async {
    try {
      appLogger.d('Translating batch of ${texts.length} texts');

      final translations = <String>[];

      for (final text in texts) {
        if (text.trim().isEmpty) {
          translations.add('');
          continue;
        }

        final result = await translate(text: text, from: from, to: to);
        
        result.when(
          success: (translated) => translations.add(translated),
          failure: (msg, _) {
            appLogger.w('Failed to translate text: $msg');
            translations.add(text); // Keep original on failure
          },
        );
      }

      appLogger.i('Batch translation completed: ${translations.length} texts');
      return Result.success(translations);
    } catch (e, stackTrace) {
      appLogger.e('Batch translation failed', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao traduzir textos em lote',
        TranslationException('Batch translation failed', e),
      );
    }
  }

  /// Check if translation is needed
  bool needsTranslation({
    required String from,
    required String to,
  }) {
    return from.toLowerCase() != to.toLowerCase();
  }
}

/// Translation exception
class TranslationException extends AppException {
  const TranslationException(super.message, [super.originalError]);
}
