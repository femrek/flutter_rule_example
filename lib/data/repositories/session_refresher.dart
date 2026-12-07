import 'package:dio/dio.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/config/env/app_env.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/data/network/dtos/auth_tokens_dto.dart';
import 'package:flutter_rule_example/data/network/dtos/jwt_token.dart';
import 'package:flutter_rule_example/data/repositories/secure_token_storage.dart';
import 'package:injectable/injectable.dart';

/// Dedicated JWT refresh service using an unauthenticated [Dio] client to avoid
/// refresh interceptor recursion.
@lazySingleton
class SessionRefresher with LoggerMixin<SessionRefresher> {
  new(AppEnv appEnv, this._tokenStorage)
    : _dio = Dio(BaseOptions(baseUrl: appEnv.apiBaseUrl));

  /// Constructor for injecting a custom [Dio] instance in tests.
  new withDio({required this._tokenStorage, required this._dio});

  final SecureTokenStorage _tokenStorage;
  final Dio _dio;

  /// Exchanges the stored refresh token for a fresh [JwtToken] pair.
  ///
  /// Throws [AuthRevokedFailure] when the server permanently rejects the
  /// refresh token (HTTP 401/403) or no refresh token exists.
  /// Throws [NetworkFailure] on transient connectivity/timeout errors without
  /// clearing stored tokens.
  Future<JwtToken> refresh() async {
    log.info('Attempting to refresh JWT session');
    final currentToken = await _tokenStorage.read();
    if (currentToken == null || currentToken.refreshToken.isEmpty) {
      log.warning('No refresh token available in storage');
      throw const AuthRevokedFailure('Missing refresh token');
    }

    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/auth/refresh',
        data: {'refresh_token': currentToken.refreshToken},
      );
      final data = response.data;
      if (data == null) {
        throw const UnknownFailure('Empty response from /auth/refresh');
      }
      final newToken = AuthTokensDto.fromJson(data).toJwtToken();
      await _tokenStorage.write(newToken);
      log.info('JWT session refreshed successfully');
      return newToken;
    } on DioException catch (e, s) {
      final statusCode = e.response?.statusCode;
      if (statusCode == 401 || statusCode == 403) {
        log.severe(
          'Refresh token permanently rejected with HTTP $statusCode',
          e,
          s,
        );
        throw const AuthRevokedFailure();
      }
      log.warning('Transient network error while refreshing session', e, s);
      throw NetworkFailure(e.message ?? 'Network error during token refresh');
    }
  }
}
