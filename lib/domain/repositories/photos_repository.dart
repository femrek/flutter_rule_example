import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/photo.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for fetching paginated [Photo] resources.
abstract interface class PhotosRepository {
  /// Fetches a single page of [Photo] items.
  Future<Either<Failure, PaginatedPage<Photo>>> getPhotos({
    required int page,
    required int limit,
  });
}
