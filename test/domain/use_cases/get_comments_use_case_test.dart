import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/comment.dart';
import 'package:flutter_rule_example/domain/models/paginated_page.dart';
import 'package:flutter_rule_example/domain/repositories/comments_repository.dart';
import 'package:flutter_rule_example/domain/use_cases/get_comments_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockCommentsRepository extends Mock implements CommentsRepository;

void main() {
  late _MockCommentsRepository repository;
  late GetCommentsUseCase useCase;

  setUp(() {
    repository = _MockCommentsRepository();
    useCase = GetCommentsUseCase(repository);
  });

  group('GetCommentsUseCase', () {
    test('delegates page and limit to CommentsRepository', () async {
      const page = PaginatedPage<Comment>(
        items: [Comment(id: 1, postId: 1, name: 'N', email: 'e', body: 'B')],
        page: 1,
        hasMore: true,
      );
      when(() => repository.getComments(page: 1, limit: 20))
          .thenAnswer((_) async => right(page));

      final result = await useCase(page: 1);

      expect(result, right<Failure, PaginatedPage<Comment>>(page));
      verify(() => repository.getComments(page: 1, limit: 20)).called(1);
    });
  });
}
