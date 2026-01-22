import 'package:flutter_test/flutter_test.dart';
import 'package:reader_narrator_android/data/models/doc_session.dart';

void main() {
  group('DocSession', () {
    test('can be created with required fields', () {
      final session = DocSession(
        id: '123',
        title: 'Test Session',
        createdAt: DateTime(2024, 1, 1),
        pages: ['Page 1', 'Page 2'],
      );

      expect(session.id, '123');
      expect(session.title, 'Test Session');
      expect(session.pages.length, 2);
      expect(session.lastPageIndex, 0);
      expect(session.lastChunkIndex, 0);
    });

    test('hasContent returns true when pages are not empty', () {
      final session = DocSession(
        id: '123',
        title: 'Test',
        createdAt: DateTime.now(),
        pages: ['Page 1'],
      );

      expect(session.hasContent, true);
    });

    test('hasContent returns false when pages are empty', () {
      final session = DocSession(
        id: '123',
        title: 'Test',
        createdAt: DateTime.now(),
        pages: [],
      );

      expect(session.hasContent, false);
    });

    test('pageCount returns correct number of pages', () {
      final session = DocSession(
        id: '123',
        title: 'Test',
        createdAt: DateTime.now(),
        pages: ['Page 1', 'Page 2', 'Page 3'],
      );

      expect(session.pageCount, 3);
    });

    test('currentPage returns correct page', () {
      final session = DocSession(
        id: '123',
        title: 'Test',
        createdAt: DateTime.now(),
        pages: ['Page 1', 'Page 2'],
        lastPageIndex: 1,
      );

      expect(session.currentPage, 'Page 2');
    });

    test('currentPage returns null for invalid index', () {
      final session = DocSession(
        id: '123',
        title: 'Test',
        createdAt: DateTime.now(),
        pages: ['Page 1'],
        lastPageIndex: 5,
      );

      expect(session.currentPage, null);
    });

    test('toJson and fromJson work correctly', () {
      final original = DocSession(
        id: '123',
        title: 'Test Session',
        createdAt: DateTime(2024, 1, 1),
        pages: ['Page 1', 'Page 2'],
        lastPageIndex: 1,
        lastChunkIndex: 2,
      );

      final json = original.toJson();
      final restored = DocSession.fromJson(json);

      expect(restored.id, original.id);
      expect(restored.title, original.title);
      expect(restored.createdAt, original.createdAt);
      expect(restored.pages, original.pages);
      expect(restored.lastPageIndex, original.lastPageIndex);
      expect(restored.lastChunkIndex, original.lastChunkIndex);
    });
  });
}
