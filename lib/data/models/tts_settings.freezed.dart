// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tts_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TtsSettings _$TtsSettingsFromJson(Map<String, dynamic> json) {
  return _TtsSettings.fromJson(json);
}

/// @nodoc
mixin _$TtsSettings {
  double get speechRate => throw _privateConstructorUsedError;
  double get pitch => throw _privateConstructorUsedError;
  String get language => throw _privateConstructorUsedError;
  bool get enableTranslation => throw _privateConstructorUsedError;
  String get sourceLanguage => throw _privateConstructorUsedError;
  String get targetLanguage => throw _privateConstructorUsedError;

  /// Serializes this TtsSettings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TtsSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TtsSettingsCopyWith<TtsSettings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TtsSettingsCopyWith<$Res> {
  factory $TtsSettingsCopyWith(
          TtsSettings value, $Res Function(TtsSettings) then) =
      _$TtsSettingsCopyWithImpl<$Res, TtsSettings>;
  @useResult
  $Res call(
      {double speechRate,
      double pitch,
      String language,
      bool enableTranslation,
      String sourceLanguage,
      String targetLanguage});
}

/// @nodoc
class _$TtsSettingsCopyWithImpl<$Res, $Val extends TtsSettings>
    implements $TtsSettingsCopyWith<$Res> {
  _$TtsSettingsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TtsSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? speechRate = null,
    Object? pitch = null,
    Object? language = null,
    Object? enableTranslation = null,
    Object? sourceLanguage = null,
    Object? targetLanguage = null,
  }) {
    return _then(_value.copyWith(
      speechRate: null == speechRate
          ? _value.speechRate
          : speechRate // ignore: cast_nullable_to_non_nullable
              as double,
      pitch: null == pitch
          ? _value.pitch
          : pitch // ignore: cast_nullable_to_non_nullable
              as double,
      language: null == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String,
      enableTranslation: null == enableTranslation
          ? _value.enableTranslation
          : enableTranslation // ignore: cast_nullable_to_non_nullable
              as bool,
      sourceLanguage: null == sourceLanguage
          ? _value.sourceLanguage
          : sourceLanguage // ignore: cast_nullable_to_non_nullable
              as String,
      targetLanguage: null == targetLanguage
          ? _value.targetLanguage
          : targetLanguage // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TtsSettingsImplCopyWith<$Res>
    implements $TtsSettingsCopyWith<$Res> {
  factory _$$TtsSettingsImplCopyWith(
          _$TtsSettingsImpl value, $Res Function(_$TtsSettingsImpl) then) =
      __$$TtsSettingsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {double speechRate,
      double pitch,
      String language,
      bool enableTranslation,
      String sourceLanguage,
      String targetLanguage});
}

/// @nodoc
class __$$TtsSettingsImplCopyWithImpl<$Res>
    extends _$TtsSettingsCopyWithImpl<$Res, _$TtsSettingsImpl>
    implements _$$TtsSettingsImplCopyWith<$Res> {
  __$$TtsSettingsImplCopyWithImpl(
      _$TtsSettingsImpl _value, $Res Function(_$TtsSettingsImpl) _then)
      : super(_value, _then);

  /// Create a copy of TtsSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? speechRate = null,
    Object? pitch = null,
    Object? language = null,
    Object? enableTranslation = null,
    Object? sourceLanguage = null,
    Object? targetLanguage = null,
  }) {
    return _then(_$TtsSettingsImpl(
      speechRate: null == speechRate
          ? _value.speechRate
          : speechRate // ignore: cast_nullable_to_non_nullable
              as double,
      pitch: null == pitch
          ? _value.pitch
          : pitch // ignore: cast_nullable_to_non_nullable
              as double,
      language: null == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as String,
      enableTranslation: null == enableTranslation
          ? _value.enableTranslation
          : enableTranslation // ignore: cast_nullable_to_non_nullable
              as bool,
      sourceLanguage: null == sourceLanguage
          ? _value.sourceLanguage
          : sourceLanguage // ignore: cast_nullable_to_non_nullable
              as String,
      targetLanguage: null == targetLanguage
          ? _value.targetLanguage
          : targetLanguage // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TtsSettingsImpl implements _TtsSettings {
  const _$TtsSettingsImpl(
      {this.speechRate = AppConstants.defaultSpeechRate,
      this.pitch = AppConstants.defaultPitch,
      this.language = AppConstants.defaultLanguage,
      this.enableTranslation = false,
      this.sourceLanguage = AppConstants.defaultSourceLanguage,
      this.targetLanguage = AppConstants.defaultTargetLanguage});

  factory _$TtsSettingsImpl.fromJson(Map<String, dynamic> json) =>
      _$$TtsSettingsImplFromJson(json);

  @override
  @JsonKey()
  final double speechRate;
  @override
  @JsonKey()
  final double pitch;
  @override
  @JsonKey()
  final String language;
  @override
  @JsonKey()
  final bool enableTranslation;
  @override
  @JsonKey()
  final String sourceLanguage;
  @override
  @JsonKey()
  final String targetLanguage;

  @override
  String toString() {
    return 'TtsSettings(speechRate: $speechRate, pitch: $pitch, language: $language, enableTranslation: $enableTranslation, sourceLanguage: $sourceLanguage, targetLanguage: $targetLanguage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TtsSettingsImpl &&
            (identical(other.speechRate, speechRate) ||
                other.speechRate == speechRate) &&
            (identical(other.pitch, pitch) || other.pitch == pitch) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.enableTranslation, enableTranslation) ||
                other.enableTranslation == enableTranslation) &&
            (identical(other.sourceLanguage, sourceLanguage) ||
                other.sourceLanguage == sourceLanguage) &&
            (identical(other.targetLanguage, targetLanguage) ||
                other.targetLanguage == targetLanguage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, speechRate, pitch, language,
      enableTranslation, sourceLanguage, targetLanguage);

  /// Create a copy of TtsSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TtsSettingsImplCopyWith<_$TtsSettingsImpl> get copyWith =>
      __$$TtsSettingsImplCopyWithImpl<_$TtsSettingsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TtsSettingsImplToJson(
      this,
    );
  }
}

abstract class _TtsSettings implements TtsSettings {
  const factory _TtsSettings(
      {final double speechRate,
      final double pitch,
      final String language,
      final bool enableTranslation,
      final String sourceLanguage,
      final String targetLanguage}) = _$TtsSettingsImpl;

  factory _TtsSettings.fromJson(Map<String, dynamic> json) =
      _$TtsSettingsImpl.fromJson;

  @override
  double get speechRate;
  @override
  double get pitch;
  @override
  String get language;
  @override
  bool get enableTranslation;
  @override
  String get sourceLanguage;
  @override
  String get targetLanguage;

  /// Create a copy of TtsSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TtsSettingsImplCopyWith<_$TtsSettingsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
