import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/models/post.dart';
import 'package:flutter_rule_example/domain/repositories/posts_repository.dart';
import 'package:flutter_rule_example/domain/use_cases/get_posts_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockPostsRepository extends Mock implements PostsRepository;

void main() {
  late _MockPostsRepository repository;
  late GetPostsUseCase useCase;

  setUp(() {
    repository = _MockPostsRepository();
    useCase = GetPostsUseCase(repository);
  });

  group('GetPostsUseCase', () {
    test('delegates page and limit to PostsRepository', () async {
      const page = PaginatedPage<Post>(
        items: [Post(id: 1, userId: 1, title: 'T', body: 'B')],
        page: 1,
        hasMore: true,
      );
      when(() => repository.getPosts(page: 1, limit: 20))
          .thenAnswer((_) async => right(page));

      final result = await useCase(page: 1);

      expect(result, right<Failure, PaginatedPage<Post>>(page));
      verify(() => repository.getPosts(page: 1, limit: 20)).called(1);
    });
  });
}
