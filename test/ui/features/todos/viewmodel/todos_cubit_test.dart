import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/todo.dart';
import 'package:flutter_rule_example/domain/use_cases/get_todos_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/features/todos/viewmodel/todos_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetTodosUseCase extends Mock implements GetTodosUseCase;

void main() {
  late _MockGetTodosUseCase getTodosUseCase;

  const todo1 = Todo(id: 1, userId: 1, title: 'Task 1', completed: true);
  const failure = NetworkFailure('Offline');

  setUp(() {
    getTodosUseCase = _MockGetTodosUseCase();
  });

  group('TodosCubit', () {
    blocTest<TodosCubit, PaginatedListState<Todo>>(
      'emits [loading, loaded] on loadInitial success',
      setUp: () {
        when(() => getTodosUseCase(page: 1)).thenAnswer(
          (_) async => right(
            const PaginatedPage<Todo>(items: [todo1], page: 1, hasMore: true),
          ),
        );
      },
      build: () => TodosCubit(getTodosUseCase),
      act: (cubit) => cubit.loadInitial(),
      expect: () => const [
        PaginatedListState<Todo>.loading(),
        PaginatedListState<Todo>.loaded(
          items: [todo1],
          currentPage: 1,
          hasMore: true,
        ),
      ],
    );

    blocTest<TodosCubit, PaginatedListState<Todo>>(
      'emits [loading, failure] on loadInitial error',
      setUp: () {
        when(() => getTodosUseCase(page: 1))
            .thenAnswer((_) async => left(failure));
      },
      build: () => TodosCubit(getTodosUseCase),
      act: (cubit) => cubit.loadInitial(),
      expect: () => const [
        PaginatedListState<Todo>.loading(),
        PaginatedListState<Todo>.failure(failure),
      ],
    );
  });
}
