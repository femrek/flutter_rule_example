import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/domain/models/album.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_rule_example/ui/features/albums/view/albums_view.dart';
import 'package:flutter_rule_example/ui/features/albums/viewmodel/albums_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _MockAlbumsCubit extends MockCubit<PaginatedListState<Album>>
    implements AlbumsCubit;

void main() {
  late _MockAlbumsCubit cubit;

  setUp(() {
    cubit = _MockAlbumsCubit();
  });

  Widget buildSubject() {
    return TranslationProvider(
      child: MaterialApp(
        home: BlocProvider<AlbumsCubit>.value(
          value: cubit,
          child: const AlbumsView(),
        ),
      ),
    );
  }

  testWidgets('AlbumsView renders PaginatedListView with Album items', (
    tester,
  ) async {
    const state = PaginatedListState<Album>.loaded(
      items: [Album(id: 1, userId: 1, title: 'Summer Memories')],
      currentPage: 1,
      hasMore: false,
    );
    whenListen(cubit, Stream.value(state), initialState: state);

    await tester.pumpWidget(buildSubject());

    expect(find.byType(PaginatedListView<Album>), findsOneWidget);
    expect(find.text(t.albums.title), findsOneWidget);
    expect(find.text('Summer Memories'), findsOneWidget);
  });
}
