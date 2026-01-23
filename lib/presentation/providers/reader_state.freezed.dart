// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reader_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ReaderState {
  DocSession? get currentSession => throw _privateConstructorUsedError;
  List<DocSession> get history => throw _privateConstructorUsedError;
  TtsSettings get ttsSettings => throw _privateConstructorUsedError;
  bool get isLoading => throw _privateConstructorUsedError;
  bool get isSpeaking => throw _privateConstructorUsedError;
  bool get isOcrRunning => throw _privateConstructorUsedError;
  bool get appendCapturedText => throw _privateConstructorUsedError;
  int get currentSpeakingPage => throw _privateConstructorUsedError;
  int get currentSpeakingChunk => throw _privateConstructorUsedError;
  int get ocrCurrentPage => throw _privateConstructorUsedError;
  int get ocrTotalPages => throw _privateConstructorUsedError;
  String? get currentFilePath => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  String? get successMessage => throw _privateConstructorUsedError;

  /// Create a copy of ReaderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ReaderStateCopyWith<ReaderState> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ReaderStateCopyWith<$Res> {
  factory $ReaderStateCopyWith(
          ReaderState value, $Res Function(ReaderState) then) =
      _$ReaderStateCopyWithImpl<$Res, ReaderState>;
  @useResult
  $Res call(
      {DocSession? currentSession,
      List<DocSession> history,
      TtsSettings ttsSettings,
      bool isLoading,
      bool isSpeaking,
      bool isOcrRunning,
      bool appendCapturedText,
      int currentSpeakingPage,
      int currentSpeakingChunk,
      int ocrCurrentPage,
      int ocrTotalPages,
      String? currentFilePath,
      String? errorMessage,
      String? successMessage});

  $DocSessionCopyWith<$Res>? get currentSession;
  $TtsSettingsCopyWith<$Res> get ttsSettings;
}

/// @nodoc
class _$ReaderStateCopyWithImpl<$Res, $Val extends ReaderState>
    implements $ReaderStateCopyWith<$Res> {
  _$ReaderStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ReaderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentSession = freezed,
    Object? history = null,
    Object? ttsSettings = null,
    Object? isLoading = null,
    Object? isSpeaking = null,
    Object? isOcrRunning = null,
    Object? appendCapturedText = null,
    Object? currentSpeakingPage = null,
    Object? currentSpeakingChunk = null,
    Object? ocrCurrentPage = null,
    Object? ocrTotalPages = null,
    Object? currentFilePath = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_value.copyWith(
      currentSession: freezed == currentSession
          ? _value.currentSession
          : currentSession // ignore: cast_nullable_to_non_nullable
              as DocSession?,
      history: null == history
          ? _value.history
          : history // ignore: cast_nullable_to_non_nullable
              as List<DocSession>,
      ttsSettings: null == ttsSettings
          ? _value.ttsSettings
          : ttsSettings // ignore: cast_nullable_to_non_nullable
              as TtsSettings,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSpeaking: null == isSpeaking
          ? _value.isSpeaking
          : isSpeaking // ignore: cast_nullable_to_non_nullable
              as bool,
      isOcrRunning: null == isOcrRunning
          ? _value.isOcrRunning
          : isOcrRunning // ignore: cast_nullable_to_non_nullable
              as bool,
      appendCapturedText: null == appendCapturedText
          ? _value.appendCapturedText
          : appendCapturedText // ignore: cast_nullable_to_non_nullable
              as bool,
      currentSpeakingPage: null == currentSpeakingPage
          ? _value.currentSpeakingPage
          : currentSpeakingPage // ignore: cast_nullable_to_non_nullable
              as int,
      currentSpeakingChunk: null == currentSpeakingChunk
          ? _value.currentSpeakingChunk
          : currentSpeakingChunk // ignore: cast_nullable_to_non_nullable
              as int,
      ocrCurrentPage: null == ocrCurrentPage
          ? _value.ocrCurrentPage
          : ocrCurrentPage // ignore: cast_nullable_to_non_nullable
              as int,
      ocrTotalPages: null == ocrTotalPages
          ? _value.ocrTotalPages
          : ocrTotalPages // ignore: cast_nullable_to_non_nullable
              as int,
      currentFilePath: freezed == currentFilePath
          ? _value.currentFilePath
          : currentFilePath // ignore: cast_nullable_to_non_nullable
              as String?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _value.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }

  /// Create a copy of ReaderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DocSessionCopyWith<$Res>? get currentSession {
    if (_value.currentSession == null) {
      return null;
    }

    return $DocSessionCopyWith<$Res>(_value.currentSession!, (value) {
      return _then(_value.copyWith(currentSession: value) as $Val);
    });
  }

  /// Create a copy of ReaderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $TtsSettingsCopyWith<$Res> get ttsSettings {
    return $TtsSettingsCopyWith<$Res>(_value.ttsSettings, (value) {
      return _then(_value.copyWith(ttsSettings: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ReaderStateImplCopyWith<$Res>
    implements $ReaderStateCopyWith<$Res> {
  factory _$$ReaderStateImplCopyWith(
          _$ReaderStateImpl value, $Res Function(_$ReaderStateImpl) then) =
      __$$ReaderStateImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {DocSession? currentSession,
      List<DocSession> history,
      TtsSettings ttsSettings,
      bool isLoading,
      bool isSpeaking,
      bool isOcrRunning,
      bool appendCapturedText,
      int currentSpeakingPage,
      int currentSpeakingChunk,
      int ocrCurrentPage,
      int ocrTotalPages,
      String? currentFilePath,
      String? errorMessage,
      String? successMessage});

  @override
  $DocSessionCopyWith<$Res>? get currentSession;
  @override
  $TtsSettingsCopyWith<$Res> get ttsSettings;
}

/// @nodoc
class __$$ReaderStateImplCopyWithImpl<$Res>
    extends _$ReaderStateCopyWithImpl<$Res, _$ReaderStateImpl>
    implements _$$ReaderStateImplCopyWith<$Res> {
  __$$ReaderStateImplCopyWithImpl(
      _$ReaderStateImpl _value, $Res Function(_$ReaderStateImpl) _then)
      : super(_value, _then);

  /// Create a copy of ReaderState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentSession = freezed,
    Object? history = null,
    Object? ttsSettings = null,
    Object? isLoading = null,
    Object? isSpeaking = null,
    Object? isOcrRunning = null,
    Object? appendCapturedText = null,
    Object? currentSpeakingPage = null,
    Object? currentSpeakingChunk = null,
    Object? ocrCurrentPage = null,
    Object? ocrTotalPages = null,
    Object? currentFilePath = freezed,
    Object? errorMessage = freezed,
    Object? successMessage = freezed,
  }) {
    return _then(_$ReaderStateImpl(
      currentSession: freezed == currentSession
          ? _value.currentSession
          : currentSession // ignore: cast_nullable_to_non_nullable
              as DocSession?,
      history: null == history
          ? _value._history
          : history // ignore: cast_nullable_to_non_nullable
              as List<DocSession>,
      ttsSettings: null == ttsSettings
          ? _value.ttsSettings
          : ttsSettings // ignore: cast_nullable_to_non_nullable
              as TtsSettings,
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
      isSpeaking: null == isSpeaking
          ? _value.isSpeaking
          : isSpeaking // ignore: cast_nullable_to_non_nullable
              as bool,
      isOcrRunning: null == isOcrRunning
          ? _value.isOcrRunning
          : isOcrRunning // ignore: cast_nullable_to_non_nullable
              as bool,
      appendCapturedText: null == appendCapturedText
          ? _value.appendCapturedText
          : appendCapturedText // ignore: cast_nullable_to_non_nullable
              as bool,
      currentSpeakingPage: null == currentSpeakingPage
          ? _value.currentSpeakingPage
          : currentSpeakingPage // ignore: cast_nullable_to_non_nullable
              as int,
      currentSpeakingChunk: null == currentSpeakingChunk
          ? _value.currentSpeakingChunk
          : currentSpeakingChunk // ignore: cast_nullable_to_non_nullable
              as int,
      ocrCurrentPage: null == ocrCurrentPage
          ? _value.ocrCurrentPage
          : ocrCurrentPage // ignore: cast_nullable_to_non_nullable
              as int,
      ocrTotalPages: null == ocrTotalPages
          ? _value.ocrTotalPages
          : ocrTotalPages // ignore: cast_nullable_to_non_nullable
              as int,
      currentFilePath: freezed == currentFilePath
          ? _value.currentFilePath
          : currentFilePath // ignore: cast_nullable_to_non_nullable
              as String?,
      errorMessage: freezed == errorMessage
          ? _value.errorMessage
          : errorMessage // ignore: cast_nullable_to_non_nullable
              as String?,
      successMessage: freezed == successMessage
          ? _value.successMessage
          : successMessage // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ReaderStateImpl extends _ReaderState {
  const _$ReaderStateImpl(
      {this.currentSession,
      final List<DocSession> history = const [],
      this.ttsSettings = const TtsSettings(),
      this.isLoading = false,
      this.isSpeaking = false,
      this.isOcrRunning = false,
      this.appendCapturedText = false,
      this.currentSpeakingPage = 0,
      this.currentSpeakingChunk = 0,
      this.ocrCurrentPage = 0,
      this.ocrTotalPages = 0,
      this.currentFilePath,
      this.errorMessage,
      this.successMessage})
      : _history = history,
        super._();

  @override
  final DocSession? currentSession;
  final List<DocSession> _history;
  @override
  @JsonKey()
  List<DocSession> get history {
    if (_history is EqualUnmodifiableListView) return _history;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_history);
  }

  @override
  @JsonKey()
  final TtsSettings ttsSettings;
  @override
  @JsonKey()
  final bool isLoading;
  @override
  @JsonKey()
  final bool isSpeaking;
  @override
  @JsonKey()
  final bool isOcrRunning;
  @override
  @JsonKey()
  final bool appendCapturedText;
  @override
  @JsonKey()
  final int currentSpeakingPage;
  @override
  @JsonKey()
  final int currentSpeakingChunk;
  @override
  @JsonKey()
  final int ocrCurrentPage;
  @override
  @JsonKey()
  final int ocrTotalPages;
  @override
  final String? currentFilePath;
  @override
  final String? errorMessage;
  @override
  final String? successMessage;

  @override
  String toString() {
    return 'ReaderState(currentSession: $currentSession, history: $history, ttsSettings: $ttsSettings, isLoading: $isLoading, isSpeaking: $isSpeaking, isOcrRunning: $isOcrRunning, appendCapturedText: $appendCapturedText, currentSpeakingPage: $currentSpeakingPage, currentSpeakingChunk: $currentSpeakingChunk, ocrCurrentPage: $ocrCurrentPage, ocrTotalPages: $ocrTotalPages, currentFilePath: $currentFilePath, errorMessage: $errorMessage, successMessage: $successMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ReaderStateImpl &&
            (identical(other.currentSession, currentSession) ||
                other.currentSession == currentSession) &&
            const DeepCollectionEquality().equals(other._history, _history) &&
            (identical(other.ttsSettings, ttsSettings) ||
                other.ttsSettings == ttsSettings) &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading) &&
            (identical(other.isSpeaking, isSpeaking) ||
                other.isSpeaking == isSpeaking) &&
            (identical(other.isOcrRunning, isOcrRunning) ||
                other.isOcrRunning == isOcrRunning) &&
            (identical(other.appendCapturedText, appendCapturedText) ||
                other.appendCapturedText == appendCapturedText) &&
            (identical(other.currentSpeakingPage, currentSpeakingPage) ||
                other.currentSpeakingPage == currentSpeakingPage) &&
            (identical(other.currentSpeakingChunk, currentSpeakingChunk) ||
                other.currentSpeakingChunk == currentSpeakingChunk) &&
            (identical(other.ocrCurrentPage, ocrCurrentPage) ||
                other.ocrCurrentPage == ocrCurrentPage) &&
            (identical(other.ocrTotalPages, ocrTotalPages) ||
                other.ocrTotalPages == ocrTotalPages) &&
            (identical(other.currentFilePath, currentFilePath) ||
                other.currentFilePath == currentFilePath) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.successMessage, successMessage) ||
                other.successMessage == successMessage));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      currentSession,
      const DeepCollectionEquality().hash(_history),
      ttsSettings,
      isLoading,
      isSpeaking,
      isOcrRunning,
      appendCapturedText,
      currentSpeakingPage,
      currentSpeakingChunk,
      ocrCurrentPage,
      ocrTotalPages,
      currentFilePath,
      errorMessage,
      successMessage);

  /// Create a copy of ReaderState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ReaderStateImplCopyWith<_$ReaderStateImpl> get copyWith =>
      __$$ReaderStateImplCopyWithImpl<_$ReaderStateImpl>(this, _$identity);
}

abstract class _ReaderState extends ReaderState {
  const factory _ReaderState(
      {final DocSession? currentSession,
      final List<DocSession> history,
      final TtsSettings ttsSettings,
      final bool isLoading,
      final bool isSpeaking,
      final bool isOcrRunning,
      final bool appendCapturedText,
      final int currentSpeakingPage,
      final int currentSpeakingChunk,
      final int ocrCurrentPage,
      final int ocrTotalPages,
      final String? currentFilePath,
      final String? errorMessage,
      final String? successMessage}) = _$ReaderStateImpl;
  const _ReaderState._() : super._();

  @override
  DocSession? get currentSession;
  @override
  List<DocSession> get history;
  @override
  TtsSettings get ttsSettings;
  @override
  bool get isLoading;
  @override
  bool get isSpeaking;
  @override
  bool get isOcrRunning;
  @override
  bool get appendCapturedText;
  @override
  int get currentSpeakingPage;
  @override
  int get currentSpeakingChunk;
  @override
  int get ocrCurrentPage;
  @override
  int get ocrTotalPages;
  @override
  String? get currentFilePath;
  @override
  String? get errorMessage;
  @override
  String? get successMessage;

  /// Create a copy of ReaderState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ReaderStateImplCopyWith<_$ReaderStateImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
