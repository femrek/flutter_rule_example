import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/domain/models/comment.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/core/widgets/paginated_list_view.dart';
import 'package:flutter_rule_example/ui/features/comments/view/comments_view.dart';
import 'package:flutter_rule_example/ui/features/comments/viewmodel/comments_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _MockCommentsCubit extends MockCubit<PaginatedListState<Comment>>
    implements CommentsCubit;

void main() {
  late _MockCommentsCubit cubit;

  setUp(() {
    cubit = _MockCommentsCubit();
  });

  Widget buildSubject() {
    return TranslationProvider(
      child: MaterialApp(
        home: BlocProvider<CommentsCubit>.value(
          value: cubit,
          child: const CommentsView(),
        ),
      ),
    );
  }

  testWidgets('CommentsView renders PaginatedListView with Comment items', (
    tester,
  ) async {
    const state = PaginatedListState<Comment>.loaded(
      items: [
        Comment(
          id: 1,
          postId: 1,
          name: 'Great Post',
          email: 'user@example.com',
          body: 'Comment body',
        ),
      ],
      currentPage: 1,
      hasMore: false,
    );
    whenListen(cubit, Stream.value(state), initialState: state);

    await tester.pumpWidget(buildSubject());

    expect(find.byType(PaginatedListView<Comment>), findsOneWidget);
    expect(find.text(t.comments.title), findsOneWidget);
    expect(find.text('Great Post'), findsOneWidget);
  });
}
