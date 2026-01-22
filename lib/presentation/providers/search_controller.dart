import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'reader_state.dart';

part 'search_controller.g.dart';

/// Controller for search operations
@riverpod
class SearchController extends _$SearchController {
  String _query = '';
  List<int> _hits = [];
  int _position = 0;

  @override
  SearchState build() {
    return const SearchState();
  }

  /// Update search query
  void updateQuery(String query) {
    _query = query.trim().toLowerCase();
    _rebuildHits();
  }

  /// Clear search
  void clear() {
    _query = '';
    _hits = [];
    _position = 0;
    state = const SearchState();
  }

  /// Rebuild search hits
  void _rebuildHits() {
    final readerState = ref.read(readerNotifierProvider);
    final session = readerState.currentSession;

    if (session == null || !session.hasContent || _query.isEmpty) {
      _hits = [];
      _position = 0;
      state = SearchState(query: _query);
      return;
    }

    final hits = <int>[];
    for (int i = 0; i < session.pages.length; i++) {
      if (session.pages[i].toLowerCase().contains(_query)) {
        hits.add(i);
      }
    }

    _hits = hits;
    _position = 0;
    
    state = SearchState(
      query: _query,
      hits: hits,
      currentPosition: _position,
    );
  }

  /// Go to previous hit
  void previousHit() {
    if (_hits.isEmpty) return;
    
    _position = (_position - 1) % _hits.length;
    if (_position < 0) _position += _hits.length;
    
    state = state.copyWith(currentPosition: _position);
  }

  /// Go to next hit
  void nextHit() {
    if (_hits.isEmpty) return;
    
    _position = (_position + 1) % _hits.length;
    
    state = state.copyWith(currentPosition: _position);
  }

  /// Get current hit page index
  int? get currentHitPage {
    if (_hits.isEmpty) return null;
    return _hits[_position];
  }

  /// Get visible page indices (filtered by search)
  List<int> getVisiblePages() {
    final readerState = ref.read(readerNotifierProvider);
    final session = readerState.currentSession;
    
    if (session == null) return [];
    if (_query.isEmpty) {
      return List.generate(session.pages.length, (i) => i);
    }
    
    return _hits;
  }
}

/// Search state model
class SearchState {
  final String query;
  final List<int> hits;
  final int currentPosition;

  const SearchState({
    this.query = '',
    this.hits = const [],
    this.currentPosition = 0,
  });

  bool get hasQuery => query.isNotEmpty;
  bool get hasHits => hits.isNotEmpty;
  int get hitCount => hits.length;

  SearchState copyWith({
    String? query,
    List<int>? hits,
    int? currentPosition,
  }) {
    return SearchState(
      query: query ?? this.query,
      hits: hits ?? this.hits,
      currentPosition: currentPosition ?? this.currentPosition,
    );
  }
}
