import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'paginated_list_state.freezed.dart';

/// Immutable state union shared across paginated resource Cubits.
@freezed
sealed class PaginatedListState<T> with _$PaginatedListState<T> {
  const factory initial() = PaginatedListInitial<T>;

  const factory loading() = PaginatedListLoading<T>;

  const factory loaded({
    required List<T> items,
    required int currentPage,
    required bool hasMore,
    @Default(false) bool isLoadingMore,
    Failure? loadMoreFailure,
  }) = PaginatedListLoaded<T>;

  const factory failure(Failure failure) = PaginatedListFailure<T>;
}
