import 'package:flutter_rule_example/domain/models/photo.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Displays a single [Photo] item with thumbnail inside a paginated list.
class PhotoListTile extends StatelessWidget {
  const new({required this.photo, super.key});

  final Photo photo;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final translations = Translations.of(context);

    return Card(
      child: ListTile(
        leading: ClipRRect(
          borderRadius: BorderRadius.circular(AppSpacing.sm),
          child: SizedBox(
            width: AppSpacing.thumbnail,
            height: AppSpacing.thumbnail,
            child: Image.network(
              photo.thumbnailUrl,
              fit: BoxFit.cover,
              semanticLabel: translations.photos.thumbnailSemanticLabel(
                title: photo.title,
              ),
              errorBuilder: (context, error, stackTrace) => ColoredBox(
                color: theme.colorScheme.surfaceContainerHighest,
                child: Icon(
                  Icons.broken_image_outlined,
                  color: theme.colorScheme.onSurfaceVariant,
                  semanticLabel: translations.photos.brokenImageSemanticLabel,
                ),
              ),
            ),
          ),
        ),
        title: Text(
          photo.title,
          style: theme.textTheme.titleSmall,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          translations.photos.meta(id: photo.id, albumId: photo.albumId),
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
