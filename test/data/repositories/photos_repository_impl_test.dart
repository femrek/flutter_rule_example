import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/data/network/commands/get_photos_command.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/photo_dto.dart';
import 'package:flutter_rule_example/data/repositories/photos_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockDioNetworkInvoker extends Mock implements DioNetworkInvoker;

class _FakeGetPhotosCommand extends Fake implements GetPhotosCommand;

void main() {
  late _MockDioNetworkInvoker invoker;
  late PhotosRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(_FakeGetPhotosCommand());
  });

  setUp(() {
    invoker = _MockDioNetworkInvoker();
    repository = PhotosRepositoryImpl(invoker);
  });

  group('PhotosRepositoryImpl', () {
    test('maps SuccessResponseResult into PaginatedPage<Photo>', () async {
      const dto = JsonListDto<PhotoDto>(
        items: [
          PhotoDto(
            id: 1,
            albumId: 1,
            title: 'Photo 1',
            url: 'https://example.com/1',
            thumbnailUrl: 'https://example.com/1-thumb',
          ),
        ],
      );
      when(() => invoker.send<JsonListDto<PhotoDto>>(any())).thenAnswer(
        (_) async => SuccessResponseResult<JsonListDto<PhotoDto>>(
          data: dto,
          statusCode: 200,
          headers: const {},
        ),
      );

      final result = await repository.getPhotos(page: 1, limit: 20);

      result.fold((_) => fail('Expected Right'), (page) {
        expect(page.items.first.title, 'Photo 1');
        expect(page.hasMore, isFalse);
      });
    });

    test('returns ApiFailure on SpecifiedResponseResult', () async {
      when(() => invoker.send<JsonListDto<PhotoDto>>(any())).thenAnswer(
        (_) async => SpecifiedResponseResult<JsonListDto<PhotoDto>>(
          statusCode: 500,
          data: const IgnoredSchema(),
          type: IgnoredSchema,
          headers: const {},
        ),
      );

      final result = await repository.getPhotos(page: 1, limit: 20);

      result.fold(
        (failure) => expect(failure, isA<ApiFailure>()),
        (_) => fail('Expected Left(ApiFailure)'),
      );
    });
  });
}
