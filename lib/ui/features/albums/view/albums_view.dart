import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/domain/models/album.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_rule_example/ui/features/albums/view/widgets/album_list_tile.dart';
import 'package:flutter_rule_example/ui/features/albums/viewmodel/albums_cubit.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation screen displaying paginated [Album] items.
class AlbumsView extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);
    final cubit = context.read<AlbumsCubit>();

    return Scaffold(
      appBar: AppBar(title: Text(translations.albums.title)),
      body: BlocBuilder<AlbumsCubit, PaginatedListState<Album>>(
        builder: (context, state) {
          return PaginatedListView<Album>(
            state: state,
            onLoadMore: cubit.loadMore,
            onRefresh: cubit.refresh,
            onRetry: cubit.loadInitial,
            itemBuilder: (context, album) => AlbumListTile(album: album),
          );
        },
      ),
    );
  }
}
