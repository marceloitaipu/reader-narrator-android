import 'package:freezed_annotation/freezed_annotation.dart';

part 'doc_session.freezed.dart';
part 'doc_session.g.dart';

/// Document session model
@freezed
class DocSession with _$DocSession {
  const factory DocSession({
    required String id,
    required String title,
    required DateTime createdAt,
    required List<String> pages,
    @Default(0) int lastPageIndex,
    @Default(0) int lastChunkIndex,
  }) = _DocSession;

  factory DocSession.fromJson(Map<String, dynamic> json) =>
      _$DocSessionFromJson(json);

  const DocSession._();

  /// Check if session has content
  bool get hasContent => pages.isNotEmpty;

  /// Get total number of pages
  int get pageCount => pages.length;

  /// Get current page text
  String? get currentPage {
    if (lastPageIndex < 0 || lastPageIndex >= pages.length) return null;
    return pages[lastPageIndex];
  }
}
