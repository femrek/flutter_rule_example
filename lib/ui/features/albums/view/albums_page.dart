import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/ui/features/albums/view/albums_view.dart';
import 'package:flutter_rule_example/ui/features/albums/viewmodel/albums_cubit.dart';
import 'package:get_it/get_it.dart';

/// Composition-root page for the Albums screen.
@RoutePage()
class AlbumsPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AlbumsCubit>(
      create: (_) {
        final cubit = GetIt.I<AlbumsCubit>();
        unawaited(cubit.loadInitial());
        return cubit;
      },
      child: const AlbumsView(),
    );
  }
}
