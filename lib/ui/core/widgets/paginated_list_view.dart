import 'package:flutter_rule_example/config/constants/pagination_constants.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/error/failure_message_mapper.dart';
import 'package:flutter_rule_example/ui/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Shared paginated [ListView] widget used across all resource screens.
///
/// Renders initial loading, initial error + retry, empty state,
/// pull-to-refresh, infinite-scroll next-page loading, and footer states.
class PaginatedListView<T> extends StatefulWidget {
  const new({
    required this.state,
    required this.itemBuilder,
    required this.onLoadMore,
    required this.onRefresh,
    required this.onRetry,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    super.key,
  });

  /// Current pagination state from the feature's Cubit.
  final PaginatedListState<T> state;

  /// Builds the visual tile for a single domain item.
  final Widget Function(BuildContext context, T item) itemBuilder;

  /// Invoked when scrolling approaches the bottom and more pages are available.
  final VoidCallback onLoadMore;

  /// Invoked when the user performs a pull-to-refresh gesture.
  final Future<void> Function() onRefresh;

  /// Invoked when the user taps Retry after an initial load failure.
  final VoidCallback onRetry;

  /// Inner padding applied to the scrollable list.
  final EdgeInsetsGeometry padding;

  @override
  State<PaginatedListView<T>> createState() => _PaginatedListViewState<T>();
}

class _PaginatedListViewState<T> extends State<PaginatedListView<T>> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;
    final state = widget.state;
    if (state is! PaginatedListLoaded<T>) return;
    if (!state.hasMore ||
        state.isLoadingMore ||
        state.loadMoreFailure != null) {
      return;
    }

    final position = _scrollController.position;
    if (position.pixels >=
        position.maxScrollExtent -
            PaginationConstants.loadMoreScrollThreshold) {
      widget.onLoadMore();
    }
  }

  @override
  Widget build(BuildContext context) {
    return switch (widget.state) {
      PaginatedListInitial<T>() || PaginatedListLoading<T>() => const Center(
        child: CircularProgressIndicator(),
      ),
      PaginatedListFailure<T>(:final failure) => _PaginatedErrorView(
        failure: failure,
        onRetry: widget.onRetry,
      ),
      final PaginatedListLoaded<T> loaded => _PaginatedLoadedList<T>(
        loaded: loaded,
        scrollController: _scrollController,
        padding: widget.padding,
        itemBuilder: widget.itemBuilder,
        onRefresh: widget.onRefresh,
        onLoadMore: widget.onLoadMore,
      ),
    };
  }
}

class _PaginatedLoadedList<T> extends StatelessWidget {
  const new({
    required this.loaded,
    required this.scrollController,
    required this.padding,
    required this.itemBuilder,
    required this.onRefresh,
    required this.onLoadMore,
  });

  final PaginatedListLoaded<T> loaded;
  final ScrollController scrollController;
  final EdgeInsetsGeometry padding;
  final Widget Function(BuildContext context, T item) itemBuilder;
  final Future<void> Function() onRefresh;
  final VoidCallback onLoadMore;

  @override
  Widget build(BuildContext context) {
    if (loaded.items.isEmpty) {
      return RefreshIndicator(
        onRefresh: onRefresh,
        child: const _PaginatedEmptyView(),
      );
    }

    final showFooter =
        loaded.isLoadingMore ||
        loaded.loadMoreFailure != null ||
        !loaded.hasMore;
    final itemCount = loaded.items.length + (showFooter ? 1 : 0);

    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView.separated(
        controller: scrollController,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: padding,
        itemCount: itemCount,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          if (index < loaded.items.length) {
            return itemBuilder(context, loaded.items[index]);
          }
          return _PaginatedFooter(
            isLoadingMore: loaded.isLoadingMore,
            loadMoreFailure: loaded.loadMoreFailure,
            hasMore: loaded.hasMore,
            onRetryLoadMore: onLoadMore,
          );
        },
      ),
    );
  }
}

class _PaginatedErrorView extends StatelessWidget {
  const new({required this.failure, required this.onRetry});

  final Failure failure;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: AppSpacing.iconLg,
              color: theme.colorScheme.error,
              semanticLabel: failure.toUiMessage(translations),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              failure.toUiMessage(translations),
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.md),
            FilledButton(
              onPressed: onRetry,
              style: FilledButton.styleFrom(
                minimumSize: const Size(
                  AppSpacing.minTapTarget,
                  AppSpacing.minTapTarget,
                ),
              ),
              child: Text(translations.pagination.retry),
            ),
          ],
        ),
      ),
    );
  }
}

class _PaginatedEmptyView extends StatelessWidget {
  const new();

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final theme = Theme.of(context);

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        SliverFillRemaining(
          hasScrollBody: false,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Text(
                translations.pagination.emptyList,
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PaginatedFooter extends StatelessWidget {
  const new({
    required this.isLoadingMore,
    required this.loadMoreFailure,
    required this.hasMore,
    required this.onRetryLoadMore,
  });

  final bool isLoadingMore;
  final Failure? loadMoreFailure;
  final bool hasMore;
  final VoidCallback onRetryLoadMore;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final theme = Theme.of(context);

    if (isLoadingMore) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (loadMoreFailure != null) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              translations.pagination.loadMoreError,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.error,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSpacing.sm),
            TextButton(
              onPressed: onRetryLoadMore,
              style: TextButton.styleFrom(
                minimumSize: const Size(
                  AppSpacing.minTapTarget,
                  AppSpacing.minTapTarget,
                ),
              ),
              child: Text(translations.pagination.retry),
            ),
          ],
        ),
      );
    }

    if (!hasMore) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Center(
          child: Text(
            translations.pagination.endOfList,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      );
    }

    return const SizedBox.shrink();
  }
}
