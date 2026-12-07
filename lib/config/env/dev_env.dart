import 'package:envied/envied.dart';
import 'package:flutter_rule_example/config/env/app_env.dart';
import 'package:injectable/injectable.dart';

part 'dev_env.g.dart';

@Envied(path: '.env.dev', obfuscate: true)
@Singleton(as: AppEnv, env: [Environment.dev])
final class DevEnv implements AppEnv {
  @EnviedField(varName: 'API_BASE_URL')
  static final String _apiBaseUrl = _DevEnv._apiBaseUrl;

  @EnviedField(varName: 'LOGGER_SERVER_URL')
  static final String _loggerServerUrl = _DevEnv._loggerServerUrl;

  @EnviedField(varName: 'LOGGER_CHANNEL')
  static final String _loggerChannel = _DevEnv._loggerChannel;

  @override
  String get apiBaseUrl => _apiBaseUrl;

  @override
  String get loggerServerUrl => _loggerServerUrl;

  @override
  String get loggerChannel => _loggerChannel;
}
