import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:dio/dio.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/config/env/app_env.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/data/network/dtos/jwt_token.dart';
import 'package:flutter_rule_example/data/repositories/secure_token_storage.dart';
import 'package:flutter_rule_example/data/repositories/session_refresher.dart';
import 'package:fresh_dio/fresh_dio.dart';
import 'package:injectable/injectable.dart';

/// DI module registering the primary HTTP client, JWT interceptor, and invoker.
@module
abstract class NetworkModule with LoggerMixin<NetworkModule> {
  @lazySingleton
  Fresh<JwtToken> fresh(
    SecureTokenStorage tokenStorage,
    SessionRefresher sessionRefresher,
  ) {
    return Fresh<JwtToken>(
      tokenHeader: (token) => {'Authorization': 'Bearer ${token.accessToken}'},
      tokenStorage: tokenStorage,
      refreshToken: (token, client) async {
        log.info('Network request returned 401. Attempting token refresh...');
        try {
          return await sessionRefresher.refresh();
        } on AuthRevokedFailure catch (e, s) {
          log.severe(
            'Permanent auth rejection during refresh; revoking token',
            e,
            s,
          );
          throw RevokeTokenException();
        } on Object catch (e, s) {
          log.warning(
            'Transient error during token refresh (offline/network drop)',
            e,
            s,
          );
          rethrow;
        }
      },
    );
  }

  @lazySingleton
  Dio dio(AppEnv env, Fresh<JwtToken> fresh) => Dio(
    BaseOptions(baseUrl: env.apiBaseUrl, responseType: ResponseType.plain),
  )..interceptors.add(fresh);

  @lazySingleton
  DioNetworkInvoker invoker(Dio dio) => DioNetworkInvoker(dio: dio);
}
