// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'doc_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DocSession _$DocSessionFromJson(Map<String, dynamic> json) {
  return _DocSession.fromJson(json);
}

/// @nodoc
mixin _$DocSession {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  DateTime get createdAt => throw _privateConstructorUsedError;
  List<String> get pages => throw _privateConstructorUsedError;
  int get lastPageIndex => throw _privateConstructorUsedError;
  int get lastChunkIndex => throw _privateConstructorUsedError;

  /// Serializes this DocSession to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocSessionCopyWith<DocSession> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocSessionCopyWith<$Res> {
  factory $DocSessionCopyWith(
          DocSession value, $Res Function(DocSession) then) =
      _$DocSessionCopyWithImpl<$Res, DocSession>;
  @useResult
  $Res call(
      {String id,
      String title,
      DateTime createdAt,
      List<String> pages,
      int lastPageIndex,
      int lastChunkIndex});
}

/// @nodoc
class _$DocSessionCopyWithImpl<$Res, $Val extends DocSession>
    implements $DocSessionCopyWith<$Res> {
  _$DocSessionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? createdAt = null,
    Object? pages = null,
    Object? lastPageIndex = null,
    Object? lastChunkIndex = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      pages: null == pages
          ? _value.pages
          : pages // ignore: cast_nullable_to_non_nullable
              as List<String>,
      lastPageIndex: null == lastPageIndex
          ? _value.lastPageIndex
          : lastPageIndex // ignore: cast_nullable_to_non_nullable
              as int,
      lastChunkIndex: null == lastChunkIndex
          ? _value.lastChunkIndex
          : lastChunkIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DocSessionImplCopyWith<$Res>
    implements $DocSessionCopyWith<$Res> {
  factory _$$DocSessionImplCopyWith(
          _$DocSessionImpl value, $Res Function(_$DocSessionImpl) then) =
      __$$DocSessionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String title,
      DateTime createdAt,
      List<String> pages,
      int lastPageIndex,
      int lastChunkIndex});
}

/// @nodoc
class __$$DocSessionImplCopyWithImpl<$Res>
    extends _$DocSessionCopyWithImpl<$Res, _$DocSessionImpl>
    implements _$$DocSessionImplCopyWith<$Res> {
  __$$DocSessionImplCopyWithImpl(
      _$DocSessionImpl _value, $Res Function(_$DocSessionImpl) _then)
      : super(_value, _then);

  /// Create a copy of DocSession
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? createdAt = null,
    Object? pages = null,
    Object? lastPageIndex = null,
    Object? lastChunkIndex = null,
  }) {
    return _then(_$DocSessionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      title: null == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: null == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime,
      pages: null == pages
          ? _value._pages
          : pages // ignore: cast_nullable_to_non_nullable
              as List<String>,
      lastPageIndex: null == lastPageIndex
          ? _value.lastPageIndex
          : lastPageIndex // ignore: cast_nullable_to_non_nullable
              as int,
      lastChunkIndex: null == lastChunkIndex
          ? _value.lastChunkIndex
          : lastChunkIndex // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DocSessionImpl extends _DocSession {
  const _$DocSessionImpl(
      {required this.id,
      required this.title,
      required this.createdAt,
      required final List<String> pages,
      this.lastPageIndex = 0,
      this.lastChunkIndex = 0})
      : _pages = pages,
        super._();

  factory _$DocSessionImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocSessionImplFromJson(json);

  @override
  final String id;
  @override
  final String title;
  @override
  final DateTime createdAt;
  final List<String> _pages;
  @override
  List<String> get pages {
    if (_pages is EqualUnmodifiableListView) return _pages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_pages);
  }

  @override
  @JsonKey()
  final int lastPageIndex;
  @override
  @JsonKey()
  final int lastChunkIndex;

  @override
  String toString() {
    return 'DocSession(id: $id, title: $title, createdAt: $createdAt, pages: $pages, lastPageIndex: $lastPageIndex, lastChunkIndex: $lastChunkIndex)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocSessionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            const DeepCollectionEquality().equals(other._pages, _pages) &&
            (identical(other.lastPageIndex, lastPageIndex) ||
                other.lastPageIndex == lastPageIndex) &&
            (identical(other.lastChunkIndex, lastChunkIndex) ||
                other.lastChunkIndex == lastChunkIndex));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      title,
      createdAt,
      const DeepCollectionEquality().hash(_pages),
      lastPageIndex,
      lastChunkIndex);

  /// Create a copy of DocSession
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocSessionImplCopyWith<_$DocSessionImpl> get copyWith =>
      __$$DocSessionImplCopyWithImpl<_$DocSessionImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DocSessionImplToJson(
      this,
    );
  }
}

abstract class _DocSession extends DocSession {
  const factory _DocSession(
      {required final String id,
      required final String title,
      required final DateTime createdAt,
      required final List<String> pages,
      final int lastPageIndex,
      final int lastChunkIndex}) = _$DocSessionImpl;
  const _DocSession._() : super._();

  factory _DocSession.fromJson(Map<String, dynamic> json) =
      _$DocSessionImpl.fromJson;

  @override
  String get id;
  @override
  String get title;
  @override
  DateTime get createdAt;
  @override
  List<String> get pages;
  @override
  int get lastPageIndex;
  @override
  int get lastChunkIndex;

  /// Create a copy of DocSession
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocSessionImplCopyWith<_$DocSessionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
