import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../core/utils/text_utils.dart';
import 'reader_state.dart';
import 'service_providers.dart';

part 'speech_controller.g.dart';

/// Controller for speech operations
@riverpod
class SpeechController extends _$SpeechController {
  @override
  void build() {}

  /// Speak a specific page
  Future<void> speakPage(int pageIndex, {required int fromChunk}) async {
    final notifier = ref.read(readerNotifierProvider.notifier);
    final session = notifier.state.currentSession;
    
    if (session == null || !session.hasContent) {
      notifier.setErrorMessage('Não há páginas para narrar.');
      return;
    }

    if (pageIndex < 0 || pageIndex >= session.pages.length) return;

    final ttsService = ref.read(ttsServiceProvider);
    await ttsService.stop();

    final pageText = session.pages[pageIndex].trim();
    if (pageText.isEmpty) {
      notifier.setErrorMessage('Página vazia.');
      return;
    }

    final chunks = TextUtils.chunkText(pageText);
    final startChunk = fromChunk.clamp(0, chunks.length);

    notifier.state = notifier.state.copyWith(
      currentSpeakingPage: pageIndex,
      currentSpeakingChunk: startChunk,
    );

    for (int ci = startChunk; ci < chunks.length; ci++) {
      // Update session progress
      final updatedSession = session.copyWith(
        lastPageIndex: pageIndex,
        lastChunkIndex: ci,
      );
      
      notifier.state = notifier.state.copyWith(
        currentSession: updatedSession,
        currentSpeakingChunk: ci,
      );
      
      await notifier._persistSession();

      // Speak chunk
      await ttsService.speak(chunks[ci]);
      await ttsService.waitWhileSpeaking();
    }

    // Finished page
    final updatedSession = session.copyWith(
      lastPageIndex: pageIndex,
      lastChunkIndex: chunks.length,
    );
    
    notifier.state = notifier.state.copyWith(
      currentSession: updatedSession,
    );
    
    await notifier._persistSession();
  }

  /// Speak all pages
  Future<void> speakAll({required bool resume}) async {
    final notifier = ref.read(readerNotifierProvider.notifier);
    final session = notifier.state.currentSession;
    
    if (session == null || !session.hasContent) {
      notifier.setErrorMessage('Não há páginas para narrar.');
      return;
    }

    int startPage = 0;
    int startChunk = 0;

    if (resume) {
      startPage = session.lastPageIndex.clamp(0, session.pages.length - 1);
      startChunk = session.lastChunkIndex;

      final pageChunks = TextUtils.chunkText(session.pages[startPage]);
      if (startChunk >= pageChunks.length) {
        if (startPage + 1 < session.pages.length) {
          startPage++;
          startChunk = 0;
        } else {
          notifier.setErrorMessage('Você já estava no final do conteúdo.');
          return;
        }
      }
    }

    for (int pi = startPage; pi < session.pages.length; pi++) {
      final chunkStart = (pi == startPage) ? startChunk : 0;
      await speakPage(pi, fromChunk: chunkStart);
    }
  }

  /// Stop speaking
  Future<void> stop() async {
    final ttsService = ref.read(ttsServiceProvider);
    await ttsService.stop();
  }
}
