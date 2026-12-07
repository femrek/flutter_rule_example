import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/data/network/commands/get_comments_command.dart';
import 'package:flutter_rule_example/data/network/dtos/comment_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/data/repositories/comments_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockDioNetworkInvoker extends Mock implements DioNetworkInvoker;

class _FakeGetCommentsCommand extends Fake implements GetCommentsCommand;

void main() {
  late _MockDioNetworkInvoker invoker;
  late CommentsRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(_FakeGetCommentsCommand());
  });

  setUp(() {
    invoker = _MockDioNetworkInvoker();
    repository = CommentsRepositoryImpl(invoker);
  });

  group('CommentsRepositoryImpl', () {
    test('maps SuccessResponseResult into PaginatedPage<Comment>', () async {
      const dto = JsonListDto<CommentDto>(
        items: [
          CommentDto(
            id: 1,
            postId: 1,
            name: 'Name 1',
            email: 'a@b.com',
            body: 'Body 1',
          ),
        ],
      );
      when(() => invoker.send<JsonListDto<CommentDto>>(any())).thenAnswer(
        (_) async => SuccessResponseResult<JsonListDto<CommentDto>>(
          data: dto,
          statusCode: 200,
          headers: const {},
        ),
      );

      final result = await repository.getComments(page: 1, limit: 20);

      result.fold((_) => fail('Expected Right'), (page) {
        expect(page.items, hasLength(1));
        expect(page.items.first.email, 'a@b.com');
        expect(page.hasMore, isFalse);
      });
    });

    test('returns ApiFailure on SpecifiedResponseResult', () async {
      when(() => invoker.send<JsonListDto<CommentDto>>(any())).thenAnswer(
        (_) async => SpecifiedResponseResult<JsonListDto<CommentDto>>(
          statusCode: 404,
          data: const IgnoredSchema(),
          type: IgnoredSchema,
          headers: const {},
        ),
      );

      final result = await repository.getComments(page: 1, limit: 20);

      result.fold(
        (failure) => expect(failure, isA<ApiFailure>()),
        (_) => fail('Expected Left(ApiFailure)'),
      );
    });
  });
}
