import 'dart:convert';

import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/data/mappers/network_result_mapper.dart';
import 'package:flutter_rule_example/data/network/commands/login_command.dart';
import 'package:flutter_rule_example/data/network/commands/logout_command.dart';
import 'package:flutter_rule_example/data/network/dtos/jwt_token.dart';
import 'package:flutter_rule_example/data/repositories/secure_token_storage.dart';
import 'package:flutter_rule_example/data/repositories/session_refresher.dart';
import 'package:flutter_rule_example/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:fresh_dio/fresh_dio.dart';
import 'package:injectable/injectable.dart';

/// Concrete [AuthRepository] backed by [DioNetworkInvoker], [Fresh],
/// [SecureTokenStorage], and [SessionRefresher].
@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl
    with LoggerMixin<AuthRepositoryImpl>
    implements AuthRepository {
  new(this._invoker, this._fresh, this._tokenStorage, this._sessionRefresher);

  final DioNetworkInvoker _invoker;
  final Fresh<JwtToken> _fresh;
  final SecureTokenStorage _tokenStorage;
  final SessionRefresher _sessionRefresher;

  @override
  Stream<bool> get authStateChanges => _fresh.authenticationStatus.map(
    (status) => status == AuthenticationStatus.authenticated,
  );

  @override
  Future<bool> get isLocallyAuthenticated async {
    final token = await _tokenStorage.read();
    final hasToken = token != null && token.accessToken.isNotEmpty;
    log.fine(() => 'isLocallyAuthenticated: $hasToken');
    return hasToken;
  }

  @override
  Future<bool> get isSessionAuthenticated async {
    final token = await _tokenStorage.read();
    if (token == null || token.accessToken.isEmpty) {
      log.info('No stored token found for session check');
      return false;
    }

    if (!_isJwtExpired(token.accessToken)) {
      log.info('Stored JWT access token is still valid');
      return true;
    }

    log.info('Stored JWT access token expired; proactively refreshing session');
    final refreshResult = await refreshSession();
    return refreshResult.isRight();
  }

  @override
  Future<Either<Failure, void>> login({
    required String email,
    required String password,
  }) async {
    log.info('Sending login request');
    final result = await _invoker.send(
      LoginCommand(email: email, password: password),
    );
    final mapped = result.toEither((dto) => dto.toJwtToken());
    return await mapped.fold<Future<Either<Failure, void>>>(
      (failure) async {
        log.warning('Login request failed: ${failure.message}');
        return left(failure);
      },
      (token) async {
        await _fresh.setToken(token);
        log.info('Login succeeded and tokens persisted');
        return right(null);
      },
    );
  }

  @override
  Future<Either<Failure, void>> logout() async {
    log.info('Executing logout');
    final result = await _invoker.send(LogoutCommand());
    result
        .toEither((_) {})
        .fold(
          (failure) => log.warning(
            'Server logout request failed (clearing local tokens anyway): '
            '${failure.message}',
          ),
          (_) => log.info('Server logout succeeded'),
        );
    await _fresh.clearToken();
    log.info('Local tokens cleared');
    return right(null);
  }

  @override
  Future<Either<Failure, void>> refreshSession() async {
    try {
      final newToken = await _sessionRefresher.refresh();
      await _fresh.setToken(newToken);
      return right(null);
    } on AuthRevokedFailure catch (e, s) {
      log.severe('Session revoked during manual refresh', e, s);
      await _fresh.clearToken();
      return left(e);
    } on Failure catch (e, s) {
      log.warning('Session refresh failed: ${e.message}', e, s);
      return left(e);
    } on Object catch (e, s) {
      log.severe('Unexpected error during session refresh', e, s);
      return left(UnknownFailure(e.toString()));
    }
  }

  bool _isJwtExpired(String jwt) {
    try {
      final parts = jwt.split('.');
      if (parts.length != 3) return true;
      final normalized = base64Url.normalize(parts[1]);
      final payload = jsonDecode(
        utf8.decode(base64Url.decode(normalized)),
      ) as Map<String, dynamic>;
      final exp = payload['exp'];
      if (exp is! int) return false;
      final expiry = DateTime.fromMillisecondsSinceEpoch(
        exp * 1000,
        isUtc: true,
      );
      return DateTime.now().toUtc().isAfter(expiry);
    } on Object catch (e, s) {
      log.warning('Failed to decode JWT exp claim; treating as expired', e, s);
      return true;
    }
  }
}
