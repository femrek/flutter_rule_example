import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/todo.dart';
import 'package:flutter_rule_example/domain/repositories/todos_repository.dart';
import 'package:flutter_rule_example/domain/use_cases/get_todos_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockTodosRepository extends Mock implements TodosRepository;

void main() {
  late _MockTodosRepository repository;
  late GetTodosUseCase useCase;

  setUp(() {
    repository = _MockTodosRepository();
    useCase = GetTodosUseCase(repository);
  });

  group('GetTodosUseCase', () {
    test('delegates page and limit to TodosRepository', () async {
      const page = PaginatedPage<Todo>(
        items: [Todo(id: 1, userId: 1, title: 'T', completed: false)],
        page: 1,
        hasMore: true,
      );
      when(() => repository.getTodos(page: 1, limit: 20))
          .thenAnswer((_) async => right(page));

      final result = await useCase(page: 1);

      expect(result, right<Failure, PaginatedPage<Todo>>(page));
      verify(() => repository.getTodos(page: 1, limit: 20)).called(1);
    });
  });
}
