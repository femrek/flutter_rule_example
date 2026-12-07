import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/comment.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/use_cases/get_comments_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/features/comments/viewmodel/comments_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetCommentsUseCase extends Mock implements GetCommentsUseCase;

void main() {
  late _MockGetCommentsUseCase getCommentsUseCase;

  const comment1 = Comment(
    id: 1,
    postId: 1,
    name: 'Name',
    email: 'a@b.com',
    body: 'Body',
  );
  const failure = NetworkFailure('Offline');

  setUp(() {
    getCommentsUseCase = _MockGetCommentsUseCase();
  });

  group('CommentsCubit', () {
    blocTest<CommentsCubit, PaginatedListState<Comment>>(
      'emits [loading, loaded] on loadInitial success',
      setUp: () {
        when(() => getCommentsUseCase(page: 1)).thenAnswer(
          (_) async => right(
            const PaginatedPage<Comment>(
              items: [comment1],
              page: 1,
              hasMore: true,
            ),
          ),
        );
      },
      build: () => CommentsCubit(getCommentsUseCase),
      act: (cubit) => cubit.loadInitial(),
      expect: () => const [
        PaginatedListState<Comment>.loading(),
        PaginatedListState<Comment>.loaded(
          items: [comment1],
          currentPage: 1,
          hasMore: true,
        ),
      ],
    );

    blocTest<CommentsCubit, PaginatedListState<Comment>>(
      'emits [loading, failure] on loadInitial error',
      setUp: () {
        when(() => getCommentsUseCase(page: 1))
            .thenAnswer((_) async => left(failure));
      },
      build: () => CommentsCubit(getCommentsUseCase),
      act: (cubit) => cubit.loadInitial(),
      expect: () => const [
        PaginatedListState<Comment>.loading(),
        PaginatedListState<Comment>.failure(failure),
      ],
    );
  });
}
