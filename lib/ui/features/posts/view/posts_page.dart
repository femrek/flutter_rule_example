import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/ui/features/posts/view/posts_view.dart';
import 'package:flutter_rule_example/ui/features/posts/viewmodel/posts_cubit.dart';
import 'package:get_it/get_it.dart';

/// Composition-root page for the Posts screen.
@RoutePage()
class PostsPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PostsCubit>(
      create: (_) {
        final cubit = GetIt.I<PostsCubit>();
        unawaited(cubit.loadInitial());
        return cubit;
      },
      child: const PostsView(),
    );
  }
}
