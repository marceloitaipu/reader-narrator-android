import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/constants/app_constants.dart';
import '../providers/reader_state.dart';
import '../providers/document_controller.dart';
import '../providers/speech_controller.dart';
import '../providers/search_controller.dart';
import '../widgets/loading_overlay.dart';
import '../widgets/page_list_item.dart';
import '../widgets/tts_controls.dart';
import '../widgets/search_bar.dart' as app_search;
import '../widgets/history_sheet.dart';
import '../widgets/translation_controls.dart';
import '../../data/models/tts_settings.dart';
import '../theme/app_theme.dart';

/// Main reader page with modern design
class ReaderPage extends ConsumerStatefulWidget {
  const ReaderPage({super.key});

  @override
  ConsumerState<ReaderPage> createState() => _ReaderPageState();
}

class _ReaderPageState extends ConsumerState<ReaderPage> with SingleTickerProviderStateMixin {
  final _titleController = TextEditingController();
  final _searchController = TextEditingController();
  late final AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _titleController.dispose();
    _searchController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(readerNotifierProvider);
    final searchState = ref.watch(searchControllerProvider);
    
    // Update title controller when session changes
    if (_titleController.text != state.sessionTitle) {
      _titleController.text = state.sessionTitle;
    }

    // Show messages
    ref.listen<ReaderState>(readerNotifierProvider, (previous, next) {
      if (next.errorMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.error_outline, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(child: Text(next.errorMessage!)),
              ],
            ),
            backgroundColor: AppTheme.errorColor,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
        ref.read(readerNotifierProvider.notifier).clearMessages();
      }
      
      if (next.successMessage != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_outline, color: Colors.white),
                const SizedBox(width: 12),
                Expanded(child: Text(next.successMessage!)),
              ],
            ),
            backgroundColor: AppTheme.successColor,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
        ref.read(readerNotifierProvider.notifier).clearMessages();
      }
    });

    final fileLabel = state.currentFilePath?.split('\\').last ?? 'Nenhum arquivo selecionado';
    final hasPdf = state.currentFilePath != null &&
        state.currentFilePath!.toLowerCase().endsWith('.pdf');

    final visibleIndices = ref
        .read(searchControllerProvider.notifier)
        .getVisiblePages();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Theme.of(context).colorScheme.background,
                Theme.of(context).colorScheme.background.withOpacity(0.9),
              ],
            ),
          ),
        ),
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.auto_stories_rounded, color: Colors.white, size: 24),
            ),
            const SizedBox(width: 12),
            const Text('Reader & Narrator'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Hist├│rico',
            onPressed: () => _showHistorySheet(context),
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.secondaryColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.history_rounded),
            ),
          ),
          IconButton(
            tooltip: 'Nova sess├úo',
            onPressed: () {
              ref.read(readerNotifierProvider.notifier).createNewSession();
              _searchController.clear();
              ref.read(searchControllerProvider.notifier).clear();
            },
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppTheme.accentColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.note_add_rounded),
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: LoadingOverlay(
        isLoading: state.isLoading,
        message: state.isOcrRunning
            ? 'OCR do PDF: p├ígina ${state.ocrCurrentPage} de ${state.ocrTotalPages}'
            : null,
        child: SafeArea(
          child: FadeTransition(
            opacity: _animationController,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // File info card
                  _buildFileInfoCard(context, fileLabel),
                  const SizedBox(height: 20),

                  // Session title
                  TextField(
                    decoration: InputDecoration(
                      labelText: 'T├¡tulo da sess├úo',
                      hintText: 'Digite um t├¡tulo para identificar esta sess├úo',
                      prefixIcon: const Icon(Icons.title_rounded),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    controller: _titleController,
                    onChanged: (v) {
                      ref
                          .read(readerNotifierProvider.notifier)
                          .updateSessionTitle(v);
                    },
                  ),

                  const SizedBox(height: 24),

                  // Action buttons
                  _buildActionButtons(context, state, hasPdf, ref),

                  const SizedBox(height: 16),

                  // Append switch
                  Container(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.primaryColor.withOpacity(0.2),
                      ),
                    ),
                    child: SwitchListTile(
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                      title: const Text('Anexar p├íginas fotografadas ao texto atual'),
                      subtitle: const Text('Novas capturas ser├úo adicionadas ao documento'),
                      value: state.appendCapturedText,
                      onChanged: (v) => ref
                          .read(readerNotifierProvider.notifier)
                          .setAppendCapturedText(v),
                    ),
                  ),

                  // Search bar
                  const SizedBox(height: 20),
                  app_search.SearchBar(
                    controller: _searchController,
                    query: searchState.query,
                    hitCount: searchState.hitCount,
                    hasQuery: searchState.hasQuery,
                    onClear: () {
                      _searchController.clear();
                      ref.read(searchControllerProvider.notifier).clear();
                    },
                    onChanged: (v) {
                      ref.read(searchControllerProvider.notifier).updateQuery(v);
                    },
                    onPrevious: () {
                      ref.read(searchControllerProvider.notifier).previousHit();
                    },
                    onNext: () {
                      ref.read(searchControllerProvider.notifier).nextHit();
                    },
                    onSpeakResult: searchState.hasHits
                        ? () async {
                            final pageIndex = ref
                                .read(searchControllerProvider.notifier)
                                .currentHitPage;
                            if (pageIndex != null) {
                              await ref
                                  .read(speechControllerProvider.notifier)
                                  .speakPage(pageIndex, fromChunk: 0);
                            }
                          }
                        : null,
                  ),

                  const SizedBox(height: 20),

                  // Translation controls
                  TranslationControls(
                    enableTranslation: state.ttsSettings.enableTranslation,
                    sourceLanguage: state.ttsSettings.sourceLanguage,
                    targetLanguage: state.ttsSettings.targetLanguage,
                    onEnableChanged: (value) {
                      final settings = state.ttsSettings.copyWith(
                        enableTranslation: value,
                      );
                      ref
                          .read(readerNotifierProvider.notifier)
                          .updateTtsSettings(settings);
                    },
                    onSourceLanguageChanged: (value) {
                      final settings = state.ttsSettings.copyWith(
                        sourceLanguage: value,
                      );
                      ref
                          .read(readerNotifierProvider.notifier)
                          .updateTtsSettings(settings);
                    },
                    onTargetLanguageChanged: (value) {
                      final settings = state.ttsSettings.copyWith(
                        targetLanguage: value,
                      );
                      ref
                          .read(readerNotifierProvider.notifier)
                          .updateTtsSettings(settings);
                    },
                  ),

                  const SizedBox(height: 20),

                  // TTS controls
                  TtsControls(
                    speechRate: state.ttsSettings.speechRate,
                    pitch: state.ttsSettings.pitch,
                    minSpeechRate: AppConstants.minSpeechRate,
                    maxSpeechRate: AppConstants.maxSpeechRate,
                    minPitch: AppConstants.minPitch,
                    maxPitch: AppConstants.maxPitch,
                    onSpeechRateChanged: (v) {
                      final settings = state.ttsSettings.copyWith(speechRate: v);
                      ref
                          .read(readerNotifierProvider.notifier)
                          .updateTtsSettings(settings);
                    },
                    onPitchChanged: (v) {
                      final settings = state.ttsSettings.copyWith(pitch: v);
                      ref
                          .read(readerNotifierProvider.notifier)
                          .updateTtsSettings(settings);
                    },
                  ),

                  const SizedBox(height: 24),

                  // Speak controls
                  _buildSpeakControls(context, state, ref),

                  const SizedBox(height: 24),

                  // Pages list
                  _buildPagesList(context, state, visibleIndices, ref),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFileInfoCard(BuildContext context, String fileLabel) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor.withOpacity(0.1),
            AppTheme.accentColor.withOpacity(0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.primaryColor.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: AppTheme.primaryGradient,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.primaryColor.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Icon(Icons.insert_drive_file_rounded, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Arquivo Atual',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  fileLabel,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context, ReaderState state, bool hasPdf, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'A├º├Áes',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onBackground,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildGradientButton(
              onPressed: state.isLoading
                  ? null
                  : () => ref
                      .read(documentControllerProvider.notifier)
                      .pickDocument(),
              icon: Icons.upload_file_rounded,
              label: 'Abrir PDF/DOCX',
              gradient: AppTheme.primaryGradient,
            ),
            _buildGradientButton(
              onPressed: state.isLoading
                  ? null
                  : () => ref
                      .read(documentControllerProvider.notifier)
                      .captureAndOcr(autoSpeak: false),
              icon: Icons.photo_camera_rounded,
              label: 'Fotografar (OCR)',
              gradient: AppTheme.accentGradient,
            ),
            _buildGradientButton(
              onPressed: state.isLoading
                  ? null
                  : () => ref
                      .read(documentControllerProvider.notifier)
                      .captureAndOcr(autoSpeak: true),
              icon: Icons.record_voice_over_rounded,
              label: 'Fotografar e narrar',
              gradient: AppTheme.successGradient,
            ),
            _buildGradientButton(
              onPressed: (state.isLoading || !hasPdf || state.isOcrRunning)
                  ? null
                  : () => ref
                      .read(documentControllerProvider.notifier)
                      .runPdfOcr(),
              icon: Icons.document_scanner_rounded,
              label: 'OCR do PDF',
              gradient: LinearGradient(
                colors: [AppTheme.secondaryColor, AppTheme.primaryColor],
              ),
            ),
            if (state.isOcrRunning)
              _buildOutlineButton(
                onPressed: () => ref
                    .read(documentControllerProvider.notifier)
                    .cancelPdfOcr(),
                icon: Icons.cancel_rounded,
                label: 'Cancelar OCR',
                color: AppTheme.errorColor,
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildGradientButton({
    required VoidCallback? onPressed,
    required IconData icon,
    required String label,
    required Gradient gradient,
  }) {
    return Material(
      elevation: onPressed != null ? 2 : 0,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            gradient: onPressed != null ? gradient : null,
            color: onPressed == null ? Colors.grey.withOpacity(0.2) : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: onPressed != null ? Colors.white : Colors.grey, size: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: onPressed != null ? Colors.white : Colors.grey,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOutlineButton({
    required VoidCallback? onPressed,
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Material(
      elevation: 0,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(color: color, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: color, size: 20),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSpeakControls(BuildContext context, ReaderState state, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Controles de Narra├º├úo',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Theme.of(context).colorScheme.onBackground,
          ),
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            _buildGradientButton(
              onPressed: (state.isLoading || !state.hasContent)
                  ? null
                  : () => ref
                      .read(speechControllerProvider.notifier)
                      .speakAll(resume: false),
              icon: Icons.play_arrow_rounded,
              label: 'Narrar do In├¡cio',
              gradient: AppTheme.successGradient,
            ),
            _buildGradientButton(
              onPressed: (state.isLoading || !state.hasContent)
                  ? null
                  : () => ref
                      .read(speechControllerProvider.notifier)
                      .speakAll(resume: true),
              icon: Icons.play_circle_rounded,
              label: 'Continuar',
              gradient: AppTheme.accentGradient,
            ),
            if (state.isSpeaking)
              _buildOutlineButton(
                onPressed: () => ref
                    .read(speechControllerProvider.notifier)
                    .stop(),
                icon: Icons.stop_circle_rounded,
                label: 'Parar',
                color: AppTheme.errorColor,
              ),
          ],
        ),
      ],
    );
  }

  Widget _buildPagesList(BuildContext context, ReaderState state, List<int> visibleIndices, WidgetRef ref) {
    if (!state.hasContent) {
      return Container(
        padding: const EdgeInsets.all(40),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppTheme.primaryColor.withOpacity(0.2),
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.description_outlined,
                size: 64,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Nenhum documento aberto',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Abra um arquivo PDF/DOCX ou use a c├ómera para come├ºar',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onBackground.withOpacity(0.6),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.primaryColor.withOpacity(0.2),
        ),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppTheme.primaryColor.withOpacity(0.1),
                  AppTheme.accentColor.withOpacity(0.1),
                ],
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.list_rounded, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'P├íginas (${visibleIndices.length}/${state.pageCount})',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Retomar: p├íg ${state.currentSession!.lastPageIndex + 1}, bloco ${state.currentSession!.lastChunkIndex + 1}',
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.accentColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            height: 400,
            padding: const EdgeInsets.all(8),
            child: ListView.separated(
              itemCount: visibleIndices.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (ctx, i) {
                final pageIndex = visibleIndices[i];
                final pageText = state.currentSession!.pages[pageIndex];

                return PageListItem(
                  pageIndex: pageIndex,
                  pageText: pageText,
                  onTap: () async {
                    await ref
                        .read(speechControllerProvider.notifier)
                        .speakPage(pageIndex, fromChunk: 0);
                  },
                  onDelete: () async {
                    await ref
                        .read(documentControllerProvider.notifier)
                        .deletePage(pageIndex);
                  },
                  onSetResumePoint: () async {
                    await ref
                        .read(documentControllerProvider.notifier)
                        .setResumePoint(pageIndex);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

              const SizedBox(height: 8),

              // Append switch
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('Anexar p├íginas fotografadas ao texto atual'),
                value: state.appendCapturedText,
                onChanged: (v) => ref
                    .read(readerNotifierProvider.notifier)
                    .setAppendCapturedText(v),
              ),

              // Search bar
              const SizedBox(height: 8),
              app_search.SearchBar(
                controller: _searchController,
                query: searchState.query,
                hitCount: searchState.hitCount,
                hasQuery: searchState.hasQuery,
                onClear: () {
                  _searchController.clear();
                  ref.read(searchControllerProvider.notifier).clear();
                },
                onChanged: (v) {
                  ref.read(searchControllerProvider.notifier).updateQuery(v);
                },
                onPrevious: () {
                  ref.read(searchControllerProvider.notifier).previousHit();
                },
                onNext: () {
                  ref.read(searchControllerProvider.notifier).nextHit();
                },
                onSpeakResult: searchState.hasHits
                    ? () async {
                        final pageIndex = ref
                            .read(searchControllerProvider.notifier)
                            .currentHitPage;
                        if (pageIndex != null) {
                          await ref
                              .read(speechControllerProvider.notifier)
                              .speakPage(pageIndex, fromChunk: 0);
                        }
                      }
                    : null,
              ),

              const SizedBox(height: 8),

              // Translation controls
              TranslationControls(
                enableTranslation: state.ttsSettings.enableTranslation,
                sourceLanguage: state.ttsSettings.sourceLanguage,
                targetLanguage: state.ttsSettings.targetLanguage,
                onEnableChanged: (value) {
                  final settings = state.ttsSettings.copyWith(
                    enableTranslation: value,
                  );
                  ref
                      .read(readerNotifierProvider.notifier)
                      .updateTtsSettings(settings);
                },
                onSourceLanguageChanged: (value) {
                  final settings = state.ttsSettings.copyWith(
                    sourceLanguage: value,
                  );
                  ref
                      .read(readerNotifierProvider.notifier)
                      .updateTtsSettings(settings);
                },
                onTargetLanguageChanged: (value) {
                  final settings = state.ttsSettings.copyWith(
                    targetLanguage: value,
                  );
                  ref
                      .read(readerNotifierProvider.notifier)
                      .updateTtsSettings(settings);
                },
              ),

              const SizedBox(height: 8),

              // TTS controls
              TtsControls(
                speechRate: state.ttsSettings.speechRate,
                pitch: state.ttsSettings.pitch,
                minSpeechRate: AppConstants.minSpeechRate,
                maxSpeechRate: AppConstants.maxSpeechRate,
                minPitch: AppConstants.minPitch,
                maxPitch: AppConstants.maxPitch,
                onSpeechRateChanged: (v) {
                  final settings = state.ttsSettings.copyWith(speechRate: v);
                  ref
                      .read(readerNotifierProvider.notifier)
                      .updateTtsSettings(settings);
                },
                onPitchChanged: (v) {
                  final settings = state.ttsSettings.copyWith(pitch: v);
                  ref
                      .read(readerNotifierProvider.notifier)
                      .updateTtsSettings(settings);
                },
              ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _showHistorySheet(BuildContext context) {
    final history = ref.read(readerNotifierProvider).history;

    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return HistorySheet(
          history: history,
          onSessionTap: (session) {
            ref.read(readerNotifierProvider.notifier).loadSession(session);
            _searchController.clear();
            ref.read(searchControllerProvider.notifier).clear();
            Navigator.pop(ctx);
          },
          onDelete: (sessionId) async {
            await ref
                .read(readerNotifierProvider.notifier)
                .deleteSession(sessionId);
            if (context.mounted) Navigator.pop(ctx);
          },
        );
      },
    );
  }
}
