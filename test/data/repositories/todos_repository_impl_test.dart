import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/data/network/commands/get_todos_command.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/todo_dto.dart';
import 'package:flutter_rule_example/data/repositories/todos_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockDioNetworkInvoker extends Mock implements DioNetworkInvoker;

class _FakeGetTodosCommand extends Fake implements GetTodosCommand;

void main() {
  late _MockDioNetworkInvoker invoker;
  late TodosRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(_FakeGetTodosCommand());
  });

  setUp(() {
    invoker = _MockDioNetworkInvoker();
    repository = TodosRepositoryImpl(invoker);
  });

  group('TodosRepositoryImpl', () {
    test('maps SuccessResponseResult into PaginatedPage<Todo>', () async {
      const dto = JsonListDto<TodoDto>(
        items: [TodoDto(id: 1, userId: 1, title: 'Task 1', completed: true)],
      );
      when(() => invoker.send<JsonListDto<TodoDto>>(any())).thenAnswer(
        (_) async => SuccessResponseResult<JsonListDto<TodoDto>>(
          data: dto,
          statusCode: 200,
          headers: const {},
        ),
      );

      final result = await repository.getTodos(page: 1, limit: 20);

      result.fold((_) => fail('Expected Right'), (page) {
        expect(page.items.first.completed, isTrue);
        expect(page.hasMore, isFalse);
      });
    });

    test('returns ApiFailure on SpecifiedResponseResult', () async {
      when(() => invoker.send<JsonListDto<TodoDto>>(any())).thenAnswer(
        (_) async => SpecifiedResponseResult<JsonListDto<TodoDto>>(
          statusCode: 500,
          data: const IgnoredSchema(),
          type: IgnoredSchema,
          headers: const {},
        ),
      );

      final result = await repository.getTodos(page: 1, limit: 20);

      result.fold(
        (failure) => expect(failure, isA<ApiFailure>()),
        (_) => fail('Expected Left(ApiFailure)'),
      );
    });
  });
}
