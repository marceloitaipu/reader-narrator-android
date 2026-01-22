import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// Translation controls widget with modern design
class TranslationControls extends StatelessWidget {
  final bool enableTranslation;
  final String sourceLanguage;
  final String targetLanguage;
  final ValueChanged<bool> onEnableChanged;
  final ValueChanged<String> onSourceLanguageChanged;
  final ValueChanged<String> onTargetLanguageChanged;

  const TranslationControls({
    super.key,
    required this.enableTranslation,
    required this.sourceLanguage,
    required this.targetLanguage,
    required this.onEnableChanged,
    required this.onSourceLanguageChanged,
    required this.onTargetLanguageChanged,
  });

  @override
  Widget build(BuildContext context) {
    final languages = {
      'en': {'name': '🇺🇸 Inglês', 'flag': '🇺🇸'},
      'pt': {'name': '🇧🇷 Português', 'flag': '🇧🇷'},
      'es': {'name': '🇪🇸 Espanhol', 'flag': '🇪🇸'},
      'fr': {'name': '🇫🇷 Francês', 'flag': '🇫🇷'},
      'de': {'name': '🇩🇪 Alemão', 'flag': '🇩🇪'},
      'it': {'name': '🇮🇹 Italiano', 'flag': '🇮🇹'},
      'ja': {'name': '🇯🇵 Japonês', 'flag': '🇯🇵'},
      'zh-cn': {'name': '🇨🇳 Chinês', 'flag': '🇨🇳'},
      'ru': {'name': '🇷🇺 Russo', 'flag': '🇷🇺'},
      'ar': {'name': '🇸🇦 Árabe', 'flag': '🇸🇦'},
    };

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.accentColor.withOpacity(0.05),
            AppTheme.successColor.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.accentColor.withOpacity(0.2),
          width: 1.5,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      gradient: AppTheme.accentGradient,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.accentColor.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.translate_rounded,
                      size: 24,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Tradução Automática',
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Theme.of(context).colorScheme.onBackground,
                              ),
                        ),
                        Text(
                          enableTranslation ? 'Ativada' : 'Desativada',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: enableTranslation
                                    ? AppTheme.successColor
                                    : Theme.of(context).colorScheme.onBackground.withOpacity(0.5),
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ],
                    ),
                  ),
                  Transform.scale(
                    scale: 1.2,
                    child: Switch(
                      value: enableTranslation,
                      onChanged: onEnableChanged,
                    ),
                  ),
                ],
              ),
              
              if (enableTranslation) ...[
                const SizedBox(height: 24),
                Container(
                  height: 2,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.accentColor.withOpacity(0.1),
                        AppTheme.accentColor.withOpacity(0.5),
                        AppTheme.accentColor.withOpacity(0.1),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                
                // Source language
                _buildLanguageSelector(
                  context,
                  label: 'Idioma de Origem',
                  icon: Icons.source_rounded,
                  value: sourceLanguage,
                  languages: languages,
                  onChanged: onSourceLanguageChanged,
                  color: AppTheme.primaryColor,
                ),
                
                const SizedBox(height: 16),
                
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: AppTheme.accentColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(
                      Icons.arrow_downward_rounded,
                      color: AppTheme.accentColor,
                      size: 20,
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                
                // Target language
                _buildLanguageSelector(
                  context,
                  label: 'Traduzir Para',
                  icon: Icons.flag_rounded,
                  value: targetLanguage,
                  languages: languages,
                  onChanged: onTargetLanguageChanged,
                  color: AppTheme.successColor,
                ),
                
                const SizedBox(height: 20),
                
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        AppTheme.accentColor.withOpacity(0.1),
                        AppTheme.successColor.withOpacity(0.1),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.accentColor.withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.accentColor.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.lightbulb_outline_rounded,
                          size: 20,
                          color: AppTheme.accentColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'O texto será traduzido automaticamente ao abrir arquivos ou fotografar páginas',
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context).colorScheme.onBackground,
                                height: 1.4,
                              ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageSelector(
    BuildContext context, {
    required String label,
    required IconData icon,
    required String value,
    required Map<String, Map<String, String>> languages,
    required ValueChanged<String> onChanged,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.3),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: color),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: color.withOpacity(0.05),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: color.withOpacity(0.2),
              ),
            ),
            child: DropdownButtonHideUnderline(
              child: ButtonTheme(
                alignedDropdown: true,
                child: DropdownButton<String>(
                  value: value,
                  isExpanded: true,
                  borderRadius: BorderRadius.circular(10),
                  icon: Icon(Icons.keyboard_arrow_down_rounded, color: color),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onBackground,
                  ),
                  dropdownColor: Theme.of(context).colorScheme.surface,
                  items: languages.entries.map((entry) {
                    return DropdownMenuItem(
                      value: entry.key,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Text(entry.value['name']!),
                      ),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    if (newValue != null) {
                      onChanged(newValue);
                    }
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
