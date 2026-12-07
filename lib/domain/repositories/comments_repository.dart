import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/comment.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for fetching paginated [Comment] resources.
abstract interface class CommentsRepository {
  /// Fetches a single page of [Comment] items.
  Future<Either<Failure, PaginatedPage<Comment>>> getComments({
    required int page,
    required int limit,
  });
}
