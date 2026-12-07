import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/todo.dart';
import 'package:flutter_rule_example/domain/use_cases/get_todos_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_cubit.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// ViewModel Cubit managing paginated [Todo] items.
@injectable
class TodosCubit extends PaginatedListCubit<Todo> with LoggerMixin<TodosCubit> {
  new(this._getTodosUseCase);

  final GetTodosUseCase _getTodosUseCase;

  @override
  Logger get cubitLog => log;

  @override
  String get resourceName => 'todos';

  @override
  Future<Either<Failure, PaginatedPage<Todo>>> fetchPage({
    required int page,
    required int limit,
  }) => _getTodosUseCase(page: page, limit: limit);
}
