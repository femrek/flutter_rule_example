import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/domain/models/photo.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_rule_example/ui/features/photos/view/photos_view.dart';
import 'package:flutter_rule_example/ui/features/photos/viewmodel/photos_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _MockPhotosCubit extends MockCubit<PaginatedListState<Photo>>
    implements PhotosCubit;

void main() {
  late _MockPhotosCubit cubit;

  setUp(() {
    cubit = _MockPhotosCubit();
  });

  Widget buildSubject() {
    return TranslationProvider(
      child: MaterialApp(
        home: BlocProvider<PhotosCubit>.value(
          value: cubit,
          child: const PhotosView(),
        ),
      ),
    );
  }

  testWidgets('PhotosView renders PaginatedListView with Photo items', (
    tester,
  ) async {
    const state = PaginatedListState<Photo>.loaded(
      items: [
        Photo(
          id: 1,
          albumId: 1,
          title: 'Sunset Photo',
          url: 'https://example.com/1',
          thumbnailUrl: 'https://example.com/1t',
        ),
      ],
      currentPage: 1,
      hasMore: false,
    );
    whenListen(cubit, Stream.value(state), initialState: state);

    await tester.pumpWidget(buildSubject());

    expect(find.byType(PaginatedListView<Photo>), findsOneWidget);
    expect(find.text(t.photos.title), findsOneWidget);
    expect(find.text('Sunset Photo'), findsOneWidget);
  });
}
