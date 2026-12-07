import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/todo.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for fetching paginated [Todo] resources.
abstract interface class TodosRepository {
  /// Fetches a single page of [Todo] items.
  Future<Either<Failure, PaginatedPage<Todo>>> getTodos({
    required int page,
    required int limit,
  });
}
