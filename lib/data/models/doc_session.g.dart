// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'doc_session.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DocSessionImpl _$$DocSessionImplFromJson(Map<String, dynamic> json) =>
    _$DocSessionImpl(
      id: json['id'] as String,
      title: json['title'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
      pages: (json['pages'] as List<dynamic>).map((e) => e as String).toList(),
      lastPageIndex: (json['lastPageIndex'] as num?)?.toInt() ?? 0,
      lastChunkIndex: (json['lastChunkIndex'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$$DocSessionImplToJson(_$DocSessionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'createdAt': instance.createdAt.toIso8601String(),
      'pages': instance.pages,
      'lastPageIndex': instance.lastPageIndex,
      'lastChunkIndex': instance.lastChunkIndex,
    };
