import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/use_cases/auth/check_auth_session_status_use_case.dart';
import 'package:flutter_rule_example/domain/use_cases/auth/login_use_case.dart';
import 'package:flutter_rule_example/domain/use_cases/auth/logout_use_case.dart';
import 'package:flutter_rule_example/domain/use_cases/auth/watch_auth_state_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/login/login_cubit.dart';
import 'package:flutter_rule_example/ui/core/bloc/login/login_state.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:mocktail/mocktail.dart';

class _MockCheckAuthSessionStatusUseCase extends Mock
    implements CheckAuthSessionStatusUseCase;

class _MockLoginUseCase extends Mock implements LoginUseCase;

class _MockLogoutUseCase extends Mock implements LogoutUseCase;

class _MockWatchAuthStateUseCase extends Mock implements WatchAuthStateUseCase;

void main() {
  late _MockCheckAuthSessionStatusUseCase checkSession;
  late _MockLoginUseCase loginUseCase;
  late _MockLogoutUseCase logoutUseCase;
  late _MockWatchAuthStateUseCase watchAuthState;
  late StreamController<bool> authStreamController;

  setUp(() {
    checkSession = _MockCheckAuthSessionStatusUseCase();
    loginUseCase = _MockLoginUseCase();
    logoutUseCase = _MockLogoutUseCase();
    watchAuthState = _MockWatchAuthStateUseCase();
    authStreamController = StreamController<bool>.broadcast();
    when(() => watchAuthState()).thenAnswer((_) => authStreamController.stream);
  });

  tearDown(() async {
    await authStreamController.close();
  });

  LoginCubit buildCubit() =>
      LoginCubit(checkSession, loginUseCase, logoutUseCase, watchAuthState);

  group('LoginCubit', () {
    blocTest<LoginCubit, LoginState>(
      'emits [loading, authenticated] when login succeeds',
      setUp: () {
        when(() => loginUseCase(email: 'a@b.com', password: 'pw'))
            .thenAnswer((_) async => right(null));
      },
      build: buildCubit,
      act: (cubit) => cubit.login(email: 'a@b.com', password: 'pw'),
      expect: () => const [LoginState.loading(), LoginState.authenticated()],
    );

    blocTest<LoginCubit, LoginState>(
      'emits [loading, failure] when login fails',
      setUp: () {
        when(() => loginUseCase(email: 'a@b.com', password: 'bad'))
            .thenAnswer((_) async => left(const NetworkFailure('offline')));
      },
      build: buildCubit,
      act: (cubit) => cubit.login(email: 'a@b.com', password: 'bad'),
      expect: () => const [
        LoginState.loading(),
        LoginState.failure(NetworkFailure('offline')),
      ],
    );
  });
}
