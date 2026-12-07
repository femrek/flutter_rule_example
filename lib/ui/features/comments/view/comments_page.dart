import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/ui/features/comments/view/comments_view.dart';
import 'package:flutter_rule_example/ui/features/comments/viewmodel/comments_cubit.dart';
import 'package:get_it/get_it.dart';

/// Composition-root page for the Comments screen.
@RoutePage()
class CommentsPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CommentsCubit>(
      create: (_) {
        final cubit = GetIt.I<CommentsCubit>();
        unawaited(cubit.loadInitial());
        return cubit;
      },
      child: const CommentsView(),
    );
  }
}
