import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/data/network/commands/get_users_command.dart';
import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/user_dto.dart';
import 'package:flutter_rule_example/data/repositories/users_repository_impl.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockDioNetworkInvoker extends Mock implements DioNetworkInvoker;

class _FakeGetUsersCommand extends Fake implements GetUsersCommand;

void main() {
  late _MockDioNetworkInvoker invoker;
  late UsersRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(_FakeGetUsersCommand());
  });

  setUp(() {
    invoker = _MockDioNetworkInvoker();
    repository = UsersRepositoryImpl(invoker);
  });

  group('UsersRepositoryImpl', () {
    test('maps SuccessResponseResult into PaginatedPage<User>', () async {
      const dto = JsonListDto<UserDto>(
        items: [
          UserDto(
            id: 1,
            name: 'Leanne Graham',
            username: 'Bret',
            email: 'leanne@example.com',
            phone: '1-770-736-8031',
            website: 'hildegard.org',
            address: UserAddressDto(
              street: 'Kulas Light',
              suite: 'Apt. 556',
              city: 'Gwenborough',
              zipcode: '92998-3874',
              geo: UserGeoDto(lat: '-37.3159', lng: '81.1496'),
            ),
            company: UserCompanyDto(
              name: 'Romaguera-Crona',
              catchPhrase: 'Multi-layered client-server neural-net',
              bs: 'harness real-time e-markets',
            ),
          ),
        ],
      );
      when(() => invoker.send<JsonListDto<UserDto>>(any())).thenAnswer(
        (_) async => SuccessResponseResult<JsonListDto<UserDto>>(
          data: dto,
          statusCode: 200,
          headers: const {},
        ),
      );

      final result = await repository.getUsers(page: 1, limit: 20);

      result.fold((_) => fail('Expected Right'), (page) {
        expect(page.items.first.name, 'Leanne Graham');
        expect(page.items.first.address.city, 'Gwenborough');
        expect(page.items.first.company.name, 'Romaguera-Crona');
        expect(page.hasMore, isFalse);
      });
    });

    test('returns ApiFailure on SpecifiedResponseResult', () async {
      when(() => invoker.send<JsonListDto<UserDto>>(any())).thenAnswer(
        (_) async => SpecifiedResponseResult<JsonListDto<UserDto>>(
          statusCode: 500,
          data: const IgnoredSchema(),
          type: IgnoredSchema,
          headers: const {},
        ),
      );

      final result = await repository.getUsers(page: 1, limit: 20);

      result.fold(
        (failure) => expect(failure, isA<ApiFailure>()),
        (_) => fail('Expected Left(ApiFailure)'),
      );
    });
  });
}
