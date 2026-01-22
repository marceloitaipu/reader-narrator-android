import 'package:freezed_annotation/freezed_annotation.dart';
import '../../core/constants/app_constants.dart';

part 'tts_settings.freezed.dart';
part 'tts_settings.g.dart';

/// TTS settings model
@freezed
class TtsSettings with _$TtsSettings {
  const factory TtsSettings({
    @Default(AppConstants.defaultSpeechRate) double speechRate,
    @Default(AppConstants.defaultPitch) double pitch,
    @Default(AppConstants.defaultLanguage) String language,
    @Default(false) bool enableTranslation,
    @Default(AppConstants.defaultSourceLanguage) String sourceLanguage,
    @Default(AppConstants.defaultTargetLanguage) String targetLanguage,
  }) = _TtsSettings;

  factory TtsSettings.fromJson(Map<String, dynamic> json) =>
      _$TtsSettingsFromJson(json);
}
