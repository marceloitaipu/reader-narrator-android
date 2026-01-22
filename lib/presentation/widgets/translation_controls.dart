import 'package:flutter/material.dart';

/// Translation controls widget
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
      'en': '🇺🇸 Inglês',
      'pt': '🇧🇷 Português',
      'es': '🇪🇸 Espanhol',
      'fr': '🇫🇷 Francês',
      'de': '🇩🇪 Alemão',
      'it': '🇮🇹 Italiano',
      'ja': '🇯🇵 Japonês',
      'zh-cn': '🇨🇳 Chinês',
      'ru': '🇷🇺 Russo',
      'ar': '🇸🇦 Árabe',
    };

    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.translate, size: 20),
                const SizedBox(width: 8),
                Text(
                  'Tradução Automática',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                Switch(
                  value: enableTranslation,
                  onChanged: onEnableChanged,
                ),
              ],
            ),
            
            if (enableTranslation) ...[
              const SizedBox(height: 12),
              const Divider(),
              const SizedBox(height: 8),
              
              // Source language
              Row(
                children: [
                  const Expanded(
                    flex: 2,
                    child: Text('Idioma de origem:'),
                  ),
                  Expanded(
                    flex: 3,
                    child: DropdownButton<String>(
                      value: sourceLanguage,
                      isExpanded: true,
                      items: languages.entries.map((entry) {
                        return DropdownMenuItem(
                          value: entry.key,
                          child: Text(entry.value),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          onSourceLanguageChanged(value);
                        }
                      },
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
              // Target language
              Row(
                children: [
                  const Expanded(
                    flex: 2,
                    child: Text('Traduzir para:'),
                  ),
                  Expanded(
                    flex: 3,
                    child: DropdownButton<String>(
                      value: targetLanguage,
                      isExpanded: true,
                      items: languages.entries.map((entry) {
                        return DropdownMenuItem(
                          value: entry.key,
                          child: Text(entry.value),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          onTargetLanguageChanged(value);
                        }
                      },
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 8),
              
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline,
                      size: 16,
                      color: Theme.of(context).colorScheme.onPrimaryContainer,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'O texto será traduzido automaticamente ao abrir arquivos ou fotografar páginas',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context)
                                  .colorScheme
                                  .onPrimaryContainer,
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
    );
  }
}
