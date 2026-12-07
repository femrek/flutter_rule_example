import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/ui/features/todos/view/todos_view.dart';
import 'package:flutter_rule_example/ui/features/todos/viewmodel/todos_cubit.dart';
import 'package:get_it/get_it.dart';

/// Composition-root page for the Todos screen.
@RoutePage()
class TodosPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TodosCubit>(
      create: (_) {
        final cubit = GetIt.I<TodosCubit>();
        unawaited(cubit.loadInitial());
        return cubit;
      },
      child: const TodosView(),
    );
  }
}
