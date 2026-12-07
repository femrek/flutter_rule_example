import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/data/mappers/network_result_mapper.dart';
import 'package:flutter_rule_example/data/network/commands/get_todos_command.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/todo.dart';
import 'package:flutter_rule_example/domain/repositories/todos_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

/// Concrete [TodosRepository] backed by [DioNetworkInvoker].
@LazySingleton(as: TodosRepository)
class TodosRepositoryImpl
    with LoggerMixin<TodosRepositoryImpl>
    implements TodosRepository {
  new(this._invoker);

  final DioNetworkInvoker _invoker;

  @override
  Future<Either<Failure, PaginatedPage<Todo>>> getTodos({
    required int page,
    required int limit,
  }) async {
    log.fine(() => 'Fetching todos page=$page limit=$limit');
    final result = await _invoker.send(
      GetTodosCommand(page: page, limit: limit),
    );
    return result.toEither((dto) {
      final items = dto.items.map((e) => e.toDomain()).toList(growable: false);
      log.info('Fetched ${items.length} todos for page $page');
      return PaginatedPage<Todo>(
        items: items,
        page: page,
        hasMore: items.length >= limit,
      );
    })..fold(
      (failure) => log.warning('Failed to fetch todos: ${failure.message}'),
      (_) {},
    );
  }
}
