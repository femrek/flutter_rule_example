import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/ui/features/users/view/users_view.dart';
import 'package:flutter_rule_example/ui/features/users/viewmodel/users_cubit.dart';
import 'package:get_it/get_it.dart';

/// Composition-root page for the Users screen.
@RoutePage()
class UsersPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<UsersCubit>(
      create: (_) {
        final cubit = GetIt.I<UsersCubit>();
        unawaited(cubit.loadInitial());
        return cubit;
      },
      child: const UsersView(),
    );
  }
}
