import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/user.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for fetching paginated [User] resources.
abstract interface class UsersRepository {
  /// Fetches a single page of [User] items.
  Future<Either<Failure, PaginatedPage<User>>> getUsers({
    required int page,
    required int limit,
  });
}
