import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/domain/models/photo.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_rule_example/ui/features/photos/view/widgets/photo_list_tile.dart';
import 'package:flutter_rule_example/ui/features/photos/viewmodel/photos_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation screen displaying paginated [Photo] items.
class PhotosView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final cubit = context.read<PhotosCubit>();

    return Scaffold(
      appBar: AppBar(title: Text(translations.photos.title)),
      body: BlocBuilder<PhotosCubit, PaginatedListState<Photo>>(
        builder: (context, state) {
          return PaginatedListView<Photo>(
            state: state,
            onLoadMore: cubit.loadMore,
            onRefresh: cubit.refresh,
            onRetry: cubit.loadInitial,
            itemBuilder: (context, photo) => PhotoListTile(photo: photo),
          );
        },
      ),
    );
  }
}
