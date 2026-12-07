import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/repositories/auth_repository.dart';
import 'package:flutter_rule_example/domain/use_cases/auth/login_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository authRepository;
  late LoginUseCase useCase;

  setUp(() {
    authRepository = _MockAuthRepository();
    useCase = LoginUseCase(authRepository);
  });

  group('LoginUseCase', () {
    test('returns ValidationFailure when email or password is empty', () async {
      final result = await useCase(email: '   ', password: '');

      expect(result.isLeft(), isTrue);
      result.fold(
        (failure) => expect(failure, isA<ValidationFailure>()),
        (_) => fail('Expected Left(ValidationFailure)'),
      );
      verifyNever(
        () => authRepository.login(
          email: any(named: 'email'),
          password: any(named: 'password'),
        ),
      );
    });

    test('delegates trimmed email and password to AuthRepository', () async {
      when(
        () =>
            authRepository.login(email: 'user@example.com', password: 'secret'),
      ).thenAnswer((_) async => right(null));

      final result = await useCase(
        email: '  user@example.com  ',
        password: 'secret',
      );

      expect(result.isRight(), isTrue);
      verify(
        () =>
            authRepository.login(email: 'user@example.com', password: 'secret'),
      ).called(1);
    });
  });
}
