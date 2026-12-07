import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/data/network/commands/get_posts_command.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/post_dto.dart';
import 'package:flutter_rule_example/data/repositories/posts_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockDioNetworkInvoker extends Mock implements DioNetworkInvoker;

class _FakeGetPostsCommand extends Fake implements GetPostsCommand;

void main() {
  late _MockDioNetworkInvoker invoker;
  late PostsRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(_FakeGetPostsCommand());
  });

  setUp(() {
    invoker = _MockDioNetworkInvoker();
    repository = PostsRepositoryImpl(invoker);
  });

  group('PostsRepositoryImpl', () {
    test('returns PaginatedPage with hasMore=true when full page', () async {
      const dto = JsonListDto<PostDto>(
        items: [
          PostDto(id: 1, userId: 1, title: 'Title 1', body: 'Body 1'),
          PostDto(id: 2, userId: 1, title: 'Title 2', body: 'Body 2'),
        ],
      );
      when(() => invoker.send<JsonListDto<PostDto>>(any())).thenAnswer(
        (_) async => SuccessResponseResult<JsonListDto<PostDto>>(
          data: dto,
          statusCode: 200,
          headers: const {},
        ),
      );

      final result = await repository.getPosts(page: 1, limit: 2);

      result.fold((_) => fail('Expected Right'), (page) {
        expect(page.items, hasLength(2));
        expect(page.items.first.title, 'Title 1');
        expect(page.page, 1);
        expect(page.hasMore, isTrue);
      });
    });

    test('returns hasMore=false when fewer items than limit', () async {
      const dto = JsonListDto<PostDto>(
        items: [PostDto(id: 1, userId: 1, title: 'Only', body: 'Body')],
      );
      when(() => invoker.send<JsonListDto<PostDto>>(any())).thenAnswer(
        (_) async => SuccessResponseResult<JsonListDto<PostDto>>(
          data: dto,
          statusCode: 200,
          headers: const {},
        ),
      );

      final result = await repository.getPosts(page: 1, limit: 20);

      result.fold(
        (_) => fail('Expected Right'),
        (page) => expect(page.hasMore, isFalse),
      );
    });

    test('returns ApiFailure on SpecifiedResponseResult', () async {
      when(() => invoker.send<JsonListDto<PostDto>>(any())).thenAnswer(
        (_) async => SpecifiedResponseResult<JsonListDto<PostDto>>(
          statusCode: 500,
          data: const IgnoredSchema(),
          type: IgnoredSchema,
          headers: const {},
        ),
      );

      final result = await repository.getPosts(page: 1, limit: 20);

      result.fold((failure) {
        expect(failure, isA<ApiFailure>());
        expect((failure as ApiFailure).statusCode, 500);
      }, (_) => fail('Expected Left(ApiFailure)'));
    });
  });
}
