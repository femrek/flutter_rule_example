import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/post.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for fetching paginated [Post] resources.
abstract interface class PostsRepository {
  /// Fetches a single page of [Post] items.
  Future<Either<Failure, PaginatedPage<Post>>> getPosts({
    required int page,
    required int limit,
  });
}
