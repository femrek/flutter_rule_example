import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/domain/use_cases/auth/check_auth_session_status_use_case.dart';
import 'package:flutter_rule_example/domain/use_cases/auth/login_use_case.dart';
import 'package:flutter_rule_example/domain/use_cases/auth/logout_use_case.dart';
import 'package:flutter_rule_example/domain/use_cases/auth/watch_auth_state_use_case.dart';
import 'package:flutter_rule_example/ui/core/bloc/login/login_state.dart';
import 'package:injectable/injectable.dart';

/// Global authentication Cubit provided at `AppRoot`.
@lazySingleton
class LoginCubit extends Cubit<LoginState> with LoggerMixin<LoginCubit> {
  new(
    this._checkAuthSessionStatusUseCase,
    this._loginUseCase,
    this._logoutUseCase,
    this._watchAuthStateUseCase,
  ) : super(const LoginState.initial()) {
    _authSubscription = _watchAuthStateUseCase().listen(_onAuthStateChanged);
  }

  final CheckAuthSessionStatusUseCase _checkAuthSessionStatusUseCase;
  final LoginUseCase _loginUseCase;
  final LogoutUseCase _logoutUseCase;
  final WatchAuthStateUseCase _watchAuthStateUseCase;

  StreamSubscription<bool>? _authSubscription;

  /// Validates the persisted session on app startup.
  Future<void> checkAuthStatus() async {
    log.info('Checking startup auth status');
    emit(const LoginState.loading());
    final isAuthenticated = await _checkAuthSessionStatusUseCase();
    if (isAuthenticated) {
      log.info('Startup auth check succeeded: authenticated');
      emit(const LoginState.authenticated());
    } else {
      log.info('Startup auth check completed: unauthenticated');
      emit(const LoginState.initial());
    }
  }

  /// Authenticates with [email] and [password].
  Future<void> login({required String email, required String password}) async {
    log.info('Login requested');
    emit(const LoginState.loading());
    final result = await _loginUseCase(email: email, password: password);
    result.fold(
      (failure) {
        log.warning('Login failed: ${failure.message}');
        emit(LoginState.failure(failure));
      },
      (_) {
        log.info('Login succeeded');
        emit(const LoginState.authenticated());
      },
    );
  }

  /// Logs out the current user.
  Future<void> logout() async {
    log.info('Logout requested');
    emit(const LoginState.loading());
    final result = await _logoutUseCase();
    result.fold(
      (failure) {
        log.warning('Logout failed: ${failure.message}');
        emit(LoginState.failure(failure));
      },
      (_) {
        log.info('Logout succeeded');
        emit(const LoginState.initial());
      },
    );
  }

  void _onAuthStateChanged(bool isAuthenticated) {
    if (!isAuthenticated && state is LoginAuthenticated) {
      log.info('Auth session revoked; transitioning to initial state');
      emit(const LoginState.initial());
    }
  }

  @override
  Future<void> close() async {
    await _authSubscription?.cancel();
    await super.close();
  }
}
