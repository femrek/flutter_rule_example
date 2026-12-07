import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/data/network/commands/login_command.dart';
import 'package:flutter_rule_example/data/network/dtos/auth_tokens_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/jwt_token.dart';
import 'package:flutter_rule_example/data/repositories/auth_repository_impl.dart';
import 'package:flutter_rule_example/data/repositories/secure_token_storage.dart';
import 'package:flutter_rule_example/data/repositories/session_refresher.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fresh_dio/fresh_dio.dart';
import 'package:mocktail/mocktail.dart';

class _MockDioNetworkInvoker extends Mock implements DioNetworkInvoker;

class _MockFresh extends Mock implements Fresh<JwtToken>;

class _MockSecureTokenStorage extends Mock implements SecureTokenStorage;

class _MockSessionRefresher extends Mock implements SessionRefresher;

class _FakeLoginCommand extends Fake implements LoginCommand;

void main() {
  late _MockDioNetworkInvoker invoker;
  late _MockFresh fresh;
  late _MockSecureTokenStorage tokenStorage;
  late _MockSessionRefresher sessionRefresher;
  late AuthRepositoryImpl repository;

  setUpAll(() {
    registerFallbackValue(_FakeLoginCommand());
    registerFallbackValue(const JwtToken(accessToken: 'a', refreshToken: 'r'));
  });

  setUp(() {
    invoker = _MockDioNetworkInvoker();
    fresh = _MockFresh();
    tokenStorage = _MockSecureTokenStorage();
    sessionRefresher = _MockSessionRefresher();
    repository = AuthRepositoryImpl(
      invoker,
      fresh,
      tokenStorage,
      sessionRefresher,
    );
  });

  group('AuthRepositoryImpl', () {
    test('login stores tokens on SuccessResponseResult', () async {
      const dto = AuthTokensDto(
        accessToken: 'access-123',
        refreshToken: 'refresh-456',
      );
      when(() => invoker.send<AuthTokensDto>(any())).thenAnswer(
        (_) async => SuccessResponseResult<AuthTokensDto>(
          data: dto,
          statusCode: 200,
          headers: const {},
        ),
      );
      when(() => fresh.setToken(any())).thenAnswer((_) async {});

      final result = await repository.login(
        email: 'user@example.com',
        password: 'password',
      );

      expect(result.isRight(), isTrue);
      verify(
        () => fresh.setToken(
          const JwtToken(
            accessToken: 'access-123',
            refreshToken: 'refresh-456',
          ),
        ),
      ).called(1);
    });

    test('login returns ApiFailure on SpecifiedResponseResult', () async {
      when(() => invoker.send<AuthTokensDto>(any())).thenAnswer(
        (_) async => SpecifiedResponseResult<AuthTokensDto>(
          statusCode: 401,
          data: const IgnoredSchema(),
          type: IgnoredSchema,
          headers: const {},
        ),
      );

      final result = await repository.login(
        email: 'user@example.com',
        password: 'wrong',
      );

      expect(result.isLeft(), isTrue);
      result.fold((failure) {
        expect(failure, isA<ApiFailure>());
        expect((failure as ApiFailure).statusCode, 401);
      }, (_) => fail('Expected Left(ApiFailure)'));
    });
  });
}
