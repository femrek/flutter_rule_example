import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/domain/models/todo.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_rule_example/ui/features/todos/view/todos_view.dart';
import 'package:flutter_rule_example/ui/features/todos/viewmodel/todos_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _MockTodosCubit extends MockCubit<PaginatedListState<Todo>>
    implements TodosCubit;

void main() {
  late _MockTodosCubit cubit;

  setUp(() {
    cubit = _MockTodosCubit();
  });

  Widget buildSubject() {
    return TranslationProvider(
      child: MaterialApp(
        home: BlocProvider<TodosCubit>.value(
          value: cubit,
          child: const TodosView(),
        ),
      ),
    );
  }

  testWidgets('TodosView renders PaginatedListView with Todo items', (
    tester,
  ) async {
    const state = PaginatedListState<Todo>.loaded(
      items: [Todo(id: 1, userId: 1, title: 'Ship Feature', completed: true)],
      currentPage: 1,
      hasMore: false,
    );
    whenListen(cubit, Stream.value(state), initialState: state);

    await tester.pumpWidget(buildSubject());

    expect(find.byType(PaginatedListView<Todo>), findsOneWidget);
    expect(find.text(t.todos.title), findsOneWidget);
    expect(find.text('Ship Feature'), findsOneWidget);
    expect(find.text(t.todos.completed), findsOneWidget);
  });
}
