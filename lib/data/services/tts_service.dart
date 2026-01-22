import 'package:flutter_tts/flutter_tts.dart';
import '../../core/errors/app_exception.dart';
import '../../core/errors/result.dart';
import '../../core/utils/logger.dart';
import '../models/tts_settings.dart';

/// Service for Text-to-Speech operations
class TtsService {
  final FlutterTts _tts = FlutterTts();
  bool _isSpeaking = false;
  
  // Callbacks
  Function()? onStart;
  Function()? onComplete;
  Function()? onCancel;
  Function(String)? onError;

  bool get isSpeaking => _isSpeaking;

  /// Initialize TTS with settings
  Future<Result<void>> initialize(TtsSettings settings) async {
    try {
      appLogger.d('Initializing TTS service');
      
      await _tts.setLanguage(settings.language);
      await _tts.setSpeechRate(settings.speechRate);
      await _tts.setPitch(settings.pitch);

      _tts.setStartHandler(() {
        _isSpeaking = true;
        onStart?.call();
      });

      _tts.setCompletionHandler(() {
        _isSpeaking = false;
        onComplete?.call();
      });

      _tts.setCancelHandler(() {
        _isSpeaking = false;
        onCancel?.call();
      });

      _tts.setErrorHandler((msg) {
        _isSpeaking = false;
        appLogger.e('TTS error: $msg');
        onError?.call(msg);
      });

      appLogger.i('TTS service initialized successfully');
      return const Result.success(null);
    } catch (e, stackTrace) {
      appLogger.e('TTS initialization failed', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao inicializar TTS',
        TtsException('TTS initialization failed', e),
      );
    }
  }

  /// Update TTS settings
  Future<Result<void>> updateSettings(TtsSettings settings) async {
    try {
      await _tts.setLanguage(settings.language);
      await _tts.setSpeechRate(settings.speechRate);
      await _tts.setPitch(settings.pitch);
      
      appLogger.d('TTS settings updated');
      return const Result.success(null);
    } catch (e, stackTrace) {
      appLogger.e('TTS settings update failed', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao atualizar configurações de TTS',
        TtsException('TTS settings update failed', e),
      );
    }
  }

  /// Speak text
  Future<Result<void>> speak(String text) async {
    try {
      if (text.trim().isEmpty) {
        return const Result.failure('Texto vazio');
      }
      
      await _tts.speak(text);
      return const Result.success(null);
    } catch (e, stackTrace) {
      appLogger.e('TTS speak failed', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao narrar texto',
        TtsException('TTS speak failed', e),
      );
    }
  }

  /// Stop speaking
  Future<Result<void>> stop() async {
    try {
      await _tts.stop();
      _isSpeaking = false;
      return const Result.success(null);
    } catch (e, stackTrace) {
      appLogger.e('TTS stop failed', error: e, stackTrace: stackTrace);
      return Result.failure(
        'Falha ao parar narração',
        TtsException('TTS stop failed', e),
      );
    }
  }

  /// Wait while speaking
  Future<void> waitWhileSpeaking() async {
    while (_isSpeaking) {
      await Future.delayed(const Duration(milliseconds: 150));
    }
  }

  /// Dispose resources
  void dispose() {
    _tts.stop();
  }
}
