import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/data/network/commands/get_albums_command.dart';
import 'package:flutter_rule_example/data/network/dtos/album_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/data/repositories/albums_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockDioNetworkInvoker extends Mock implements DioNetworkInvoker;

class _FakeGetAlbumsCommand extends Fake implements GetAlbumsCommand;

void main() {
  late _MockDioNetworkInvoker invoker;
  late AlbumsRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(_FakeGetAlbumsCommand());
  });

  setUp(() {
    invoker = _MockDioNetworkInvoker();
    repository = AlbumsRepositoryImpl(invoker);
  });

  group('AlbumsRepositoryImpl', () {
    test('maps SuccessResponseResult into PaginatedPage<Album>', () async {
      const dto = JsonListDto<AlbumDto>(
        items: [AlbumDto(id: 1, userId: 1, title: 'Album 1')],
      );
      when(() => invoker.send<JsonListDto<AlbumDto>>(any())).thenAnswer(
        (_) async => SuccessResponseResult<JsonListDto<AlbumDto>>(
          data: dto,
          statusCode: 200,
          headers: const {},
        ),
      );

      final result = await repository.getAlbums(page: 1, limit: 1);

      result.fold((_) => fail('Expected Right'), (page) {
        expect(page.items.first.title, 'Album 1');
        expect(page.hasMore, isTrue);
      });
    });

    test('returns ApiFailure on SpecifiedResponseResult', () async {
      when(() => invoker.send<JsonListDto<AlbumDto>>(any())).thenAnswer(
        (_) async => SpecifiedResponseResult<JsonListDto<AlbumDto>>(
          statusCode: 503,
          data: const IgnoredSchema(),
          type: IgnoredSchema,
          headers: const {},
        ),
      );

      final result = await repository.getAlbums(page: 1, limit: 20);

      result.fold(
        (failure) => expect(failure, isA<ApiFailure>()),
        (_) => fail('Expected Left(ApiFailure)'),
      );
    });
  });
}
