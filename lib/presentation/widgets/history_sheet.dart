import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../data/models/doc_session.dart';

/// History sheet widget
class HistorySheet extends StatelessWidget {
  final List<DocSession> history;
  final ValueChanged<DocSession> onSessionTap;
  final ValueChanged<String> onDelete;

  const HistorySheet({
    super.key,
    required this.history,
    required this.onSessionTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    if (history.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          'Histórico vazio. Abra um arquivo ou faça OCR para salvar.',
        ),
      );
    }

    return ListView.separated(
      itemCount: history.length,
      separatorBuilder: (_, __) => const Divider(height: 1),
      itemBuilder: (ctx, i) {
        final session = history[i];
        final dateFormat = DateFormat('dd/MM/yyyy HH:mm');
        final subtitle =
            '${session.pages.length} página(s) • ${dateFormat.format(session.createdAt)}';

        return ListTile(
          title: Text(session.title),
          subtitle: Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          onTap: () => onSessionTap(session),
          trailing: IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () => onDelete(session.id),
          ),
        );
      },
    );
  }
}
