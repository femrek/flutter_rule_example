import 'dart:async';

import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/config/env/app_env.dart';
import 'package:flutter_rule_example/data/network/invoker/logger_network_invoker.dart';
import 'package:flutter_rule_example/domain/models/app_settings.dart';
import 'package:flutter_rule_example/domain/repositories/logging_repository.dart';
import 'package:flutter_rule_example/domain/repositories/settings_repository.dart';
import 'package:injectable/injectable.dart';

/// Initializes and switches the `flutter_remote_logging` pipeline.
///
/// Pre-resolved during DI setup so logging is active before any dependent
/// services, cubits, or widgets are created.
@Singleton(as: LoggingRepository)
class LoggingRepositoryImpl implements LoggingRepository {
  new({required this._invoker, required this._appEnv});

  final LoggerNetworkInvoker _invoker;
  final AppEnv _appEnv;

  RemoteLogging? _remoteLogging;
  LocalLogging? _localLogging;

  @preResolve
  @factoryMethod
  static Future<LoggingRepositoryImpl> create(
    LoggerNetworkInvoker invoker,
    AppEnv appEnv,
    SettingsRepository settingsRepository,
  ) async {
    final repository = LoggingRepositoryImpl(invoker: invoker, appEnv: appEnv);
    final settingsResult = await settingsRepository.getSettings();
    final allowRemoteLogging = settingsResult.fold(
      (_) => const AppSettings().allowRemoteLogging,
      (settings) => settings.allowRemoteLogging,
    );
    await repository.setRemoteLoggingEnabled(
      allowRemoteLogging: allowRemoteLogging,
    );
    return repository;
  }

  @override
  Future<void> setRemoteLoggingEnabled({
    required bool allowRemoteLogging,
  }) async {
    if (_remoteLogging != null) {
      await _remoteLogging!.stop(flush: false);
      _remoteLogging = null;
    }
    if (_localLogging != null) {
      _localLogging!.stop();
      _localLogging = null;
    }

    if (allowRemoteLogging) {
      final remote = await FlutterRemoteLogging.initRemote(
        remoteLoggingConfig: RemoteLoggingConfig(
          gatewayUrl: _appEnv.loggerServerUrl,
          channelId: _appEnv.loggerChannel,
        ),
      );
      _remoteLogging = remote;
      unawaited(remote.start(_invoker));
    } else {
      _localLogging = await FlutterRemoteLogging.initLocalOnly(
        localLoggingConfig: const LocalLoggingConfig(),
      );
    }
  }
}
