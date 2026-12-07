import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/post.dart';
import 'package:flutter_rule_example/domain/use_cases/get_posts_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/paginated_list/paginated_list_state.dart';
import 'package:flutter_rule_example/ui/features/posts/viewmodel/posts_cubit.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockGetPostsUseCase extends Mock implements GetPostsUseCase;

void main() {
  late _MockGetPostsUseCase getPostsUseCase;

  const post1 = Post(id: 1, userId: 1, title: 'Post 1', body: 'Body 1');
  const post2 = Post(id: 2, userId: 1, title: 'Post 2', body: 'Body 2');
  const networkFailure = NetworkFailure('Offline');

  setUp(() {
    getPostsUseCase = _MockGetPostsUseCase();
  });

  group('PostsCubit', () {
    blocTest<PostsCubit, PaginatedListState<Post>>(
      'emits [loading, loaded] when loadInitial succeeds',
      setUp: () {
        when(() => getPostsUseCase(page: 1)).thenAnswer(
          (_) async => right(
            const PaginatedPage<Post>(items: [post1], page: 1, hasMore: true),
          ),
        );
      },
      build: () => PostsCubit(getPostsUseCase),
      act: (cubit) => cubit.loadInitial(),
      expect: () => const [
        PaginatedListState<Post>.loading(),
        PaginatedListState<Post>.loaded(
          items: [post1],
          currentPage: 1,
          hasMore: true,
        ),
      ],
    );

    blocTest<PostsCubit, PaginatedListState<Post>>(
      'emits [loading, failure] when loadInitial fails',
      setUp: () {
        when(() => getPostsUseCase(page: 1))
            .thenAnswer((_) async => left(networkFailure));
      },
      build: () => PostsCubit(getPostsUseCase),
      act: (cubit) => cubit.loadInitial(),
      expect: () => const [
        PaginatedListState<Post>.loading(),
        PaginatedListState<Post>.failure(networkFailure),
      ],
    );

    blocTest<PostsCubit, PaginatedListState<Post>>(
      'appends items on loadMore and updates hasMore',
      setUp: () {
        when(() => getPostsUseCase(page: 2)).thenAnswer(
          (_) async => right(
            const PaginatedPage<Post>(items: [post2], page: 2, hasMore: false),
          ),
        );
      },
      build: () => PostsCubit(getPostsUseCase),
      seed: () => const PaginatedListState<Post>.loaded(
        items: [post1],
        currentPage: 1,
        hasMore: true,
      ),
      act: (cubit) => cubit.loadMore(),
      expect: () => const [
        PaginatedListState<Post>.loaded(
          items: [post1],
          currentPage: 1,
          hasMore: true,
          isLoadingMore: true,
        ),
        PaginatedListState<Post>.loaded(
          items: [post1, post2],
          currentPage: 2,
          hasMore: false,
        ),
      ],
    );

    blocTest<PostsCubit, PaginatedListState<Post>>(
      'preserves loaded items and sets loadMoreFailure when loadMore fails',
      setUp: () {
        when(() => getPostsUseCase(page: 2))
            .thenAnswer((_) async => left(networkFailure));
      },
      build: () => PostsCubit(getPostsUseCase),
      seed: () => const PaginatedListState<Post>.loaded(
        items: [post1],
        currentPage: 1,
        hasMore: true,
      ),
      act: (cubit) => cubit.loadMore(),
      expect: () => const [
        PaginatedListState<Post>.loaded(
          items: [post1],
          currentPage: 1,
          hasMore: true,
          isLoadingMore: true,
        ),
        PaginatedListState<Post>.loaded(
          items: [post1],
          currentPage: 1,
          hasMore: true,
          loadMoreFailure: networkFailure,
        ),
      ],
    );

    blocTest<PostsCubit, PaginatedListState<Post>>(
      'does nothing on loadMore when hasMore is false',
      build: () => PostsCubit(getPostsUseCase),
      seed: () => const PaginatedListState<Post>.loaded(
        items: [post1],
        currentPage: 1,
        hasMore: false,
      ),
      act: (cubit) => cubit.loadMore(),
      expect: () => const <PaginatedListState<Post>>[],
    );

    blocTest<PostsCubit, PaginatedListState<Post>>(
      'replaces items with page 1 on refresh',
      setUp: () {
        when(() => getPostsUseCase(page: 1)).thenAnswer(
          (_) async => right(
            const PaginatedPage<Post>(items: [post2], page: 1, hasMore: true),
          ),
        );
      },
      build: () => PostsCubit(getPostsUseCase),
      seed: () => const PaginatedListState<Post>.loaded(
        items: [post1],
        currentPage: 2,
        hasMore: false,
      ),
      act: (cubit) => cubit.refresh(),
      expect: () => const [
        PaginatedListState<Post>.loaded(
          items: [post2],
          currentPage: 1,
          hasMore: true,
        ),
      ],
    );
  });
}
