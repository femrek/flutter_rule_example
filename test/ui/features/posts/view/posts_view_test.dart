import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/domain/models/post.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_rule_example/ui/features/posts/view/posts_view.dart';
import 'package:flutter_rule_example/ui/features/posts/viewmodel/posts_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _MockPostsCubit extends MockCubit<PaginatedListState<Post>>
    implements PostsCubit;

void main() {
  late _MockPostsCubit cubit;

  setUp(() {
    cubit = _MockPostsCubit();
  });

  Widget buildSubject() {
    return TranslationProvider(
      child: MaterialApp(
        home: BlocProvider<PostsCubit>.value(
          value: cubit,
          child: const PostsView(),
        ),
      ),
    );
  }

  testWidgets('PostsView renders PaginatedListView with Post items', (
    tester,
  ) async {
    const state = PaginatedListState<Post>.loaded(
      items: [Post(id: 1, userId: 1, title: 'Hello Post', body: 'Post body')],
      currentPage: 1,
      hasMore: false,
    );
    whenListen(cubit, Stream.value(state), initialState: state);

    await tester.pumpWidget(buildSubject());

    expect(find.byType(PaginatedListView<Post>), findsOneWidget);
    expect(find.text(t.posts.title), findsOneWidget);
    expect(find.text('Hello Post'), findsOneWidget);
  });
}
