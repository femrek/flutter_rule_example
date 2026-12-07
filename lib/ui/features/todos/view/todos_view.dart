import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/domain/models/todo.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_rule_example/ui/features/todos/view/widgets/todo_list_tile.dart';
import 'package:flutter_rule_example/ui/features/todos/viewmodel/todos_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation screen displaying paginated [Todo] items.
class TodosView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final cubit = context.read<TodosCubit>();

    return Scaffold(
      appBar: AppBar(title: Text(translations.todos.title)),
      body: BlocBuilder<TodosCubit, PaginatedListState<Todo>>(
        builder: (context, state) {
          return PaginatedListView<Todo>(
            state: state,
            onLoadMore: cubit.loadMore,
            onRefresh: cubit.refresh,
            onRetry: cubit.loadInitial,
            itemBuilder: (context, todo) => TodoListTile(todo: todo),
          );
        },
      ),
    );
  }
}
