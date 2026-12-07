import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/routing/app_router.gr.dart';
import 'package:flutter_rule_example/ui/core/error/failure_message_mapper.dart';
import 'package:flutter_rule_example/ui/core/theme/app_spacing.dart';
import 'package:flutter_rule_example/ui/features/home/view/widgets/resource_nav_card.dart';
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_cubit.dart';
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_state.dart';
import 'package:material_ui/material_ui.dart';

/// Home screen presentation widget with navigation buttons for the 6
/// JSONPlaceholder resource screens.
class HomeView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(translations.home.title)),
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return switch (state) {
            HomeInitial() ||
            HomeLoading() => const Center(child: CircularProgressIndicator()),
            HomeLoaded() => const _HomeResourcesBody(),
            HomeFailure(:final failure) => Center(
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Text(
                  failure.toUiMessage(translations),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          };
        },
      ),
    );
  }
}

class _HomeResourcesBody extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final translations = Translations.of(context);
    final resources = translations.home.resources;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  translations.home.placeholderTitle,
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  translations.home.placeholderSubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          ResourceNavCard(
            icon: Icons.article_outlined,
            title: resources.posts,
            subtitle: resources.postsSubtitle,
            onTap: () => context.router.push(const PostsRoute()),
          ),
          const SizedBox(height: AppSpacing.sm),
          ResourceNavCard(
            icon: Icons.comment_outlined,
            title: resources.comments,
            subtitle: resources.commentsSubtitle,
            onTap: () => context.router.push(const CommentsRoute()),
          ),
          const SizedBox(height: AppSpacing.sm),
          ResourceNavCard(
            icon: Icons.photo_album_outlined,
            title: resources.albums,
            subtitle: resources.albumsSubtitle,
            onTap: () => context.router.push(const AlbumsRoute()),
          ),
          const SizedBox(height: AppSpacing.sm),
          ResourceNavCard(
            icon: Icons.photo_library_outlined,
            title: resources.photos,
            subtitle: resources.photosSubtitle,
            onTap: () => context.router.push(const PhotosRoute()),
          ),
          const SizedBox(height: AppSpacing.sm),
          ResourceNavCard(
            icon: Icons.checklist_outlined,
            title: resources.todos,
            subtitle: resources.todosSubtitle,
            onTap: () => context.router.push(const TodosRoute()),
          ),
          const SizedBox(height: AppSpacing.sm),
          ResourceNavCard(
            icon: Icons.people_outline,
            title: resources.users,
            subtitle: resources.usersSubtitle,
            onTap: () => context.router.push(const UsersRoute()),
          ),
        ],
      ),
    );
  }
}
