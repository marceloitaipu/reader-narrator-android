import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/doc_session.dart';
import '../../data/models/tts_settings.dart';
import 'service_providers.dart';

part 'reader_state.freezed.dart';
part 'reader_state.g.dart';

/// Reader state
@freezed
class ReaderState with _$ReaderState {
  const factory ReaderState({
    DocSession? currentSession,
    @Default([]) List<DocSession> history,
    @Default(TtsSettings()) TtsSettings ttsSettings,
    @Default(false) bool isLoading,
    @Default(false) bool isSpeaking,
    @Default(false) bool isOcrRunning,
    @Default(false) bool appendCapturedText,
    @Default(0) int currentSpeakingPage,
    @Default(0) int currentSpeakingChunk,
    @Default(0) int ocrCurrentPage,
    @Default(0) int ocrTotalPages,
    String? currentFilePath,
    String? errorMessage,
    String? successMessage,
  }) = _ReaderState;

  const ReaderState._();

  bool get hasSession => currentSession != null;
  bool get hasContent => currentSession?.hasContent ?? false;
  String get sessionTitle => currentSession?.title ?? 'Sessão nova';
  int get pageCount => currentSession?.pageCount ?? 0;
}

/// Reader state notifier
@riverpod
class ReaderNotifier extends _$ReaderNotifier {
  @override
  ReaderState build() {
    // Inicialização assíncrona deve ser feita fora do build
    Future.microtask(() async {
      await _loadHistory();
      await _initializeTts();
    });
    
    // Criar sessão vazia inicial
    final session = DocSession(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: 'Sessão nova',
      createdAt: DateTime.now(),
      pages: [],
    );
    
    return ReaderState(currentSession: session);
  }

  /// Initialize TTS
  Future<void> _initializeTts() async {
    final ttsService = ref.read(ttsServiceProvider);
    
    ttsService.onStart = () {
      state = state.copyWith(isSpeaking: true);
    };
    
    ttsService.onComplete = () {
      state = state.copyWith(isSpeaking: false);
    };
    
    ttsService.onCancel = () {
      state = state.copyWith(isSpeaking: false);
    };
    
    ttsService.onError = (msg) {
      state = state.copyWith(
        isSpeaking: false,
        errorMessage: 'Erro no TTS: $msg',
      );
    };
    
    await ttsService.initialize(state.ttsSettings);
  }

  /// Load history from storage
  Future<void> _loadHistory() async {
    final storageService = ref.read(storageServiceProvider);
    final result = await storageService.loadSessions();
    
    result.when(
      success: (sessions) {
        state = state.copyWith(history: sessions);
      },
      failure: (message, _) {
        state = state.copyWith(errorMessage: message);
      },
    );
  }

  /// Create new session
  void _createNewSession() {
    final session = DocSession(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: 'Sessão nova',
      createdAt: DateTime.now(),
      pages: [],
    );
    
    state = state.copyWith(
      currentSession: session,
      currentFilePath: null,
      currentSpeakingPage: 0,
      currentSpeakingChunk: 0,
    );
  }

  /// Create new session (public)
  void createNewSession({String title = 'Sessão nova'}) {
    final session = DocSession(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
      createdAt: DateTime.now(),
      pages: [],
    );
    
    state = state.copyWith(
      currentSession: session,
      currentFilePath: null,
      currentSpeakingPage: 0,
      currentSpeakingChunk: 0,
    );
  }

  /// Save current session to history
  Future<void> persistSession() async {
    final session = state.currentSession;
    if (session == null || !session.hasContent) return;

    var history = List<DocSession>.from(state.history);
    final existingIndex = history.indexWhere((s) => s.id == session.id);
    
    if (existingIndex >= 0) {
      history[existingIndex] = session;
    } else {
      history.insert(0, session);
    }
    
    history.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    
    state = state.copyWith(history: history);
    
    final storageService = ref.read(storageServiceProvider);
    await storageService.saveSessions(history);
  }

  /// Update TTS settings
  Future<void> updateTtsSettings(TtsSettings settings) async {
    state = state.copyWith(ttsSettings: settings);
    
    final ttsService = ref.read(ttsServiceProvider);
    await ttsService.updateSettings(settings);
  }

  /// Set append captured text flag
  void setAppendCapturedText(bool value) {
    state = state.copyWith(appendCapturedText: value);
  }

  /// Update session title
  Future<void> updateSessionTitle(String title) async {
    final session = state.currentSession;
    if (session == null) return;
    
    final updatedSession = session.copyWith(
      title: title.trim().isEmpty ? 'Sessão' : title.trim(),
    );
    
    state = state.copyWith(currentSession: updatedSession);
    await persistSession();
  }

  /// Load session from history
  void loadSession(DocSession session) {
    state = state.copyWith(
      currentSession: session,
      currentFilePath: null,
    );
  }

  /// Delete session from history
  Future<void> deleteSession(String sessionId) async {
    var history = List<DocSession>.from(state.history);
    history.removeWhere((s) => s.id == sessionId);
    
    state = state.copyWith(history: history);
    
    if (state.currentSession?.id == sessionId) {
      _createNewSession();
    }
    
    final storageService = ref.read(storageServiceProvider);
    await storageService.saveSessions(history);
  }

  /// Set success message
  void setSuccessMessage(String message) {
    state = state.copyWith(successMessage: message);
  }

  /// Set error message
  void setErrorMessage(String message) {
    state = state.copyWith(errorMessage: message);
  }

  /// Clear messages
  void clearMessages() {
    state = state.copyWith(
      successMessage: null,
      errorMessage: null,
    );
  }
}
