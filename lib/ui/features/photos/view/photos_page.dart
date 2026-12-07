import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/ui/features/photos/view/photos_view.dart';
import 'package:flutter_rule_example/ui/features/photos/viewmodel/photos_cubit.dart';
import 'package:get_it/get_it.dart';

/// Composition-root page for the Photos screen.
@RoutePage()
class PhotosPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PhotosCubit>(
      create: (_) {
        final cubit = GetIt.I<PhotosCubit>();
        unawaited(cubit.loadInitial());
        return cubit;
      },
      child: const PhotosView(),
    );
  }
}
