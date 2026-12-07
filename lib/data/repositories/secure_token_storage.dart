import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/data/network/dtos/jwt_token.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:fresh_dio/fresh_dio.dart';
import 'package:injectable/injectable.dart';

/// Encrypted [TokenStorage] implementation backed by [FlutterSecureStorage].
@lazySingleton
class SecureTokenStorage
    with LoggerMixin<SecureTokenStorage>
    implements TokenStorage<JwtToken> {
  new(this._storage);

  static const _accessTokenKey = 'auth_access_token';
  static const _refreshTokenKey = 'auth_refresh_token';

  final FlutterSecureStorage _storage;

  @override
  Future<JwtToken?> read() async {
    log.finest('Reading JWT tokens from secure storage');
    final accessToken = await _storage.read(key: _accessTokenKey);
    final refreshToken = await _storage.read(key: _refreshTokenKey);
    if (accessToken == null ||
        accessToken.isEmpty ||
        refreshToken == null ||
        refreshToken.isEmpty) {
      return null;
    }
    return JwtToken(accessToken: accessToken, refreshToken: refreshToken);
  }

  @override
  Future<void> write(JwtToken token) async {
    log.fine('Writing JWT tokens to secure storage');
    await _storage.write(key: _accessTokenKey, value: token.accessToken);
    await _storage.write(key: _refreshTokenKey, value: token.refreshToken);
  }

  @override
  Future<void> delete() async {
    log.info('Deleting JWT tokens from secure storage');
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
  }
}
