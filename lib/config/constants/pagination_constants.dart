/// Constants controlling paginated list fetching and scroll triggers.
abstract final class PaginationConstants {
  /// Default number of items requested per page.
  static const int defaultPageSize = 20;

  /// Distance in pixels from the bottom of a scrollable list at which the next
  /// page request is triggered.
  static const double loadMoreScrollThreshold = 200;
}
