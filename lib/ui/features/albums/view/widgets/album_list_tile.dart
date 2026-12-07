import 'package:flutter_rule_example/domain/models/album.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:material_ui/material_ui.dart';

/// Displays a single [Album] item inside a paginated list.
class AlbumListTile extends StatelessWidget {
  const new({required this.album, super.key});

  final Album album;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final translations = Translations.of(context);

    return Card(
      child: ListTile(
        leading: Icon(
          Icons.photo_album_outlined,
          color: theme.colorScheme.primary,
          semanticLabel: translations.albums.iconSemanticLabel,
        ),
        title: Text(album.title, style: theme.textTheme.titleMedium),
        subtitle: Text(
          translations.albums.meta(id: album.id, userId: album.userId),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
