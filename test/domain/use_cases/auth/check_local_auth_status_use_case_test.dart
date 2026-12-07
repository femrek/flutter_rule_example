import 'package:flutter_rule_example/domain/repositories/auth_repository.dart';
import 'package:flutter_rule_example/domain/use_cases/auth/check_local_auth_status_use_case.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class _MockAuthRepository extends Mock implements AuthRepository;

void main() {
  late _MockAuthRepository authRepository;
  late CheckLocalAuthStatusUseCase useCase;

  setUp(() {
    authRepository = _MockAuthRepository();
    useCase = CheckLocalAuthStatusUseCase(authRepository);
  });

  test('returns local authentication status from repository', () async {
    when(() => authRepository.isLocallyAuthenticated)
        .thenAnswer((_) async => true);

    final result = await useCase();

    expect(result, isTrue);
    verify(() => authRepository.isLocallyAuthenticated).called(1);
  });
}
