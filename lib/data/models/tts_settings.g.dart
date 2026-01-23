// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tts_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TtsSettingsImpl _$$TtsSettingsImplFromJson(Map<String, dynamic> json) =>
    _$TtsSettingsImpl(
      speechRate: (json['speechRate'] as num?)?.toDouble() ??
          AppConstants.defaultSpeechRate,
      pitch: (json['pitch'] as num?)?.toDouble() ?? AppConstants.defaultPitch,
      language: json['language'] as String? ?? AppConstants.defaultLanguage,
      enableTranslation: json['enableTranslation'] as bool? ?? false,
      sourceLanguage: json['sourceLanguage'] as String? ??
          AppConstants.defaultSourceLanguage,
      targetLanguage: json['targetLanguage'] as String? ??
          AppConstants.defaultTargetLanguage,
    );

Map<String, dynamic> _$$TtsSettingsImplToJson(_$TtsSettingsImpl instance) =>
    <String, dynamic>{
      'speechRate': instance.speechRate,
      'pitch': instance.pitch,
      'language': instance.language,
      'enableTranslation': instance.enableTranslation,
      'sourceLanguage': instance.sourceLanguage,
      'targetLanguage': instance.targetLanguage,
    };
