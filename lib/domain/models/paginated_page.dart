import 'package:freezed_annotation/freezed_annotation.dart';

part 'paginated_page.freezed.dart';

/// A single page of paginated items returned by a repository or use case.
@freezed
abstract class PaginatedPage<T> with _$PaginatedPage<T> {
  const factory({
    required List<T> items,
    required int page,
    required bool hasMore,
  }) = _PaginatedPage<T>;
}
