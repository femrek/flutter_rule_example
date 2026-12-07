import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/ui/features/home/view/home_view.dart';
import 'package:flutter_rule_example/ui/features/home/viewmodel/home_cubit.dart';
import 'package:get_it/get_it.dart';

/// Composition-root page for the Home screen.
///
/// Resolves [HomeCubit] via `GetIt` and delegates rendering to [HomeView].
@RoutePage()
class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HomeCubit>(
      create: (_) => GetIt.I<HomeCubit>()..load(),
      child: const HomeView(),
    );
  }
}
