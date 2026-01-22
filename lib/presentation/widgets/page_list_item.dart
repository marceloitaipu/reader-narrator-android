import 'package:flutter/material.dart';
import '../../core/utils/text_utils.dart';

/// Page list item widget
class PageListItem extends StatelessWidget {
  final int pageIndex;
  final String pageText;
  final VoidCallback onTap;
  final VoidCallback onDelete;
  final VoidCallback onSetResumePoint;

  const PageListItem({
    super.key,
    required this.pageIndex,
    required this.pageText,
    required this.onTap,
    required this.onDelete,
    required this.onSetResumePoint,
  });

  @override
  Widget build(BuildContext context) {
    final preview = TextUtils.getPreview(pageText);

    return ListTile(
      title: Text('Página ${pageIndex + 1}'),
      subtitle: Text(
        preview,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      onTap: onTap,
      trailing: PopupMenuButton<String>(
        onSelected: (value) {
          if (value == 'delete') {
            onDelete();
          } else if (value == 'resume_here') {
            onSetResumePoint();
          }
        },
        itemBuilder: (_) => const [
          PopupMenuItem(
            value: 'resume_here',
            child: Text('Retomar a partir daqui'),
          ),
          PopupMenuItem(
            value: 'delete',
            child: Text('Excluir página'),
          ),
        ],
      ),
    );
  }
}
