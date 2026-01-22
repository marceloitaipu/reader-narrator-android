import 'package:flutter/material.dart';

/// Search bar widget with navigation
class SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final String query;
  final int hitCount;
  final bool hasQuery;
  final VoidCallback onClear;
  final ValueChanged<String> onChanged;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback? onSpeakResult;

  const SearchBar({
    super.key,
    required this.controller,
    required this.query,
    required this.hitCount,
    required this.hasQuery,
    required this.onClear,
    required this.onChanged,
    required this.onPrevious,
    required this.onNext,
    this.onSpeakResult,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TextField(
          controller: controller,
          decoration: InputDecoration(
            border: const OutlineInputBorder(),
            labelText: 'Buscar nas páginas',
            hintText: 'Ex.: "capítulo", "dosagem"...',
            suffixIcon: query.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: onClear,
                  ),
          ),
          onChanged: onChanged,
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Text(
              query.trim().isEmpty
                  ? 'Busca: desativada'
                  : 'Resultados: $hitCount',
            ),
            const Spacer(),
            IconButton(
              tooltip: 'Anterior',
              onPressed: hitCount == 0 ? null : onPrevious,
              icon: const Icon(Icons.chevron_left),
            ),
            IconButton(
              tooltip: 'Próximo',
              onPressed: hitCount == 0 ? null : onNext,
              icon: const Icon(Icons.chevron_right),
            ),
            if (onSpeakResult != null)
              ElevatedButton(
                onPressed: hitCount == 0 ? null : onSpeakResult,
                child: const Text('Narrar resultado'),
              ),
          ],
        ),
      ],
    );
  }
}
