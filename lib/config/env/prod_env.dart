import 'package:envied/envied.dart';
import 'package:flutter_rule_example/config/env/app_env.dart';
import 'package:injectable/injectable.dart';

part 'prod_env.g.dart';

@Envied(path: '.env.prod', obfuscate: true)
@Singleton(as: AppEnv, env: [Environment.prod])
final class ProdEnv implements AppEnv {
  @EnviedField(varName: 'API_BASE_URL')
  static final String _apiBaseUrl = _ProdEnv._apiBaseUrl;

  @EnviedField(varName: 'LOGGER_SERVER_URL')
  static final String _loggerServerUrl = _ProdEnv._loggerServerUrl;

  @EnviedField(varName: 'LOGGER_CHANNEL')
  static final String _loggerChannel = _ProdEnv._loggerChannel;

  @override
  String get apiBaseUrl => _apiBaseUrl;

  @override
  String get loggerServerUrl => _loggerServerUrl;

  @override
  String get loggerChannel => _loggerChannel;
}
