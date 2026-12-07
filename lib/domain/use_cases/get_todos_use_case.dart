import 'package:flutter_rule_example/config/constants/pagination_constants.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/todo.dart';
import 'package:flutter_rule_example/domain/repositories/todos_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:remote_logging/remote_logging.dart';

/// Fetches a paginated page of [Todo] items.
@injectable
class GetTodosUseCase with LoggerMixin<GetTodosUseCase> {
  new(this._todosRepository);

  final TodosRepository _todosRepository;

  Future<Either<Failure, PaginatedPage<Todo>>> call({
    required int page,
    int limit = PaginationConstants.defaultPageSize,
  }) {
    log.fine(() => 'Executing GetTodosUseCase(page: $page, limit: $limit)');
    return _todosRepository.getTodos(page: page, limit: limit);
  }
}
