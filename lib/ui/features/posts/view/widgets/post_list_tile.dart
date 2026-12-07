import 'package:flutter_rule_example/domain/models/post.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Displays a single [Post] item inside a paginated list.
class PostListTile extends StatelessWidget {
  const new({required this.post, super.key});

  final Post post;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final translations = Translations.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              translations.posts.meta(id: post.id, userId: post.userId),
              style: theme.textTheme.labelSmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(post.title, style: theme.textTheme.titleMedium),
            const SizedBox(height: AppSpacing.xs),
            Text(
              post.body,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
