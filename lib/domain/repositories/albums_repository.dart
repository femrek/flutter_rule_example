import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/album.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for fetching paginated [Album] resources.
abstract interface class AlbumsRepository {
  /// Fetches a single page of [Album] items.
  Future<Either<Failure, PaginatedPage<Album>>> getAlbums({
    required int page,
    required int limit,
  });
}
