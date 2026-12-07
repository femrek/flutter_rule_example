import 'package:dart_network_layer_dio/dart_network_layer_dio.dart';
import 'package:dio/dio.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/config/env/app_env.dart';
import 'package:flutter_rule_example/core/utils/loggers.dart';
import 'package:injectable/injectable.dart';

/// Dedicated network invoker for transmitting remote log batches.
///
/// Uses a separate [Dio] client and detached [appLocalLogger] so log transport
/// traffic never interferes with business requests or triggers logging loops.
@singleton
class LoggerNetworkInvoker extends DioNetworkInvoker
    with LoggerMixin<LoggerNetworkInvoker> {
  new(AppEnv appEnv)
    : super(
        dio: Dio(
          BaseOptions(
            baseUrl: appEnv.loggerServerUrl,
            responseType: ResponseType.plain,
          ),
        ),
        networkLoggerStrategy: DefaultNetworkLogger(logger: appLocalLogger),
      );
}
