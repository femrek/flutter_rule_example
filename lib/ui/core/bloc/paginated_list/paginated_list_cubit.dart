import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/config/constants/pagination_constants.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:fpdart/fpdart.dart';

/// Base pagination [Cubit] shared by all paginated resource screens.
///
/// Subclasses inject their feature-specific UseCase and implement [fetchPage].
abstract class PaginatedListCubit<T> extends Cubit<PaginatedListState<T>> {
  new({this.pageSize = PaginationConstants.defaultPageSize})
    : super(PaginatedListState<T>.initial());

  /// Number of items requested per page.
  final int pageSize;

  /// Logger provided by the concrete subclass via [LoggerMixin].
  Logger get cubitLog;

  /// Human-readable resource name used in structured log entries.
  String get resourceName;

  /// Fetches a single page from the feature's domain UseCase.
  Future<Either<Failure, PaginatedPage<T>>> fetchPage({
    required int page,
    required int limit,
  });

  /// Loads the initial first page of items.
  Future<void> loadInitial() async {
    cubitLog.info('Loading initial $resourceName page (limit: $pageSize)');
    emit(PaginatedListState<T>.loading());

    final result = await fetchPage(page: 1, limit: pageSize);
    if (isClosed) return;

    result.fold(
      (failure) {
        cubitLog.warning(
          'Initial $resourceName load failed: ${failure.message}',
        );
        emit(PaginatedListState<T>.failure(failure));
      },
      (pageData) {
        cubitLog.info(
          'Loaded ${pageData.items.length} $resourceName items '
          '(page: ${pageData.page}, hasMore: ${pageData.hasMore})',
        );
        emit(
          PaginatedListState<T>.loaded(
            items: List<T>.unmodifiable(pageData.items),
            currentPage: pageData.page,
            hasMore: pageData.hasMore,
          ),
        );
      },
    );
  }

  /// Appends the next page of items when more pages are available.
  Future<void> loadMore() async {
    final current = state;
    if (current is! PaginatedListLoaded<T>) return;
    if (!current.hasMore || current.isLoadingMore) return;

    final nextPage = current.currentPage + 1;
    cubitLog.info('Loading more $resourceName (page: $nextPage)');
    emit(current.copyWith(isLoadingMore: true, loadMoreFailure: null));

    final result = await fetchPage(page: nextPage, limit: pageSize);
    if (isClosed) return;

    result.fold(
      (failure) {
        cubitLog.warning(
          'Failed loading $resourceName page $nextPage: ${failure.message}',
        );
        emit(current.copyWith(isLoadingMore: false, loadMoreFailure: failure));
      },
      (pageData) {
        final merged = List<T>.unmodifiable([
          ...current.items,
          ...pageData.items,
        ]);
        cubitLog.info(
          'Appended ${pageData.items.length} $resourceName items '
          '(total: ${merged.length}, hasMore: ${pageData.hasMore})',
        );
        emit(
          PaginatedListState<T>.loaded(
            items: merged,
            currentPage: pageData.page,
            hasMore: pageData.hasMore,
          ),
        );
      },
    );
  }

  /// Reloads page 1 from scratch, replacing any previously loaded items.
  Future<void> refresh() async {
    cubitLog.info('Refreshing $resourceName list');
    final previous = state;
    final result = await fetchPage(page: 1, limit: pageSize);
    if (isClosed) return;

    result.fold(
      (failure) {
        cubitLog.warning('Refreshing $resourceName failed: ${failure.message}');
        if (previous is PaginatedListLoaded<T>) {
          emit(
            previous.copyWith(isLoadingMore: false, loadMoreFailure: failure),
          );
        } else {
          emit(PaginatedListState<T>.failure(failure));
        }
      },
      (pageData) {
        cubitLog.info(
          'Refreshed $resourceName with ${pageData.items.length} items '
          '(hasMore: ${pageData.hasMore})',
        );
        emit(
          PaginatedListState<T>.loaded(
            items: List<T>.unmodifiable(pageData.items),
            currentPage: pageData.page,
            hasMore: pageData.hasMore,
          ),
        );
      },
    );
  }
}
