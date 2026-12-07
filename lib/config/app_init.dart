import 'package:flutter/foundation.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/di/injection.dart';
import 'package:injectable/injectable.dart';

/// Runs ordered application bootstrap: DI, remote logging, and error hooks.
class AppInit with LoggerMixin<AppInit> {
  /// Initializes DI (including `@preResolve` logging) and attaches global
  /// Flutter framework error reporting.
  Future<void> init({String environment = Environment.dev}) async {
    await configureDependencies(environment: environment);

    FlutterError.onError = (details) {
      log.severe('Uncaught Flutter error', details.exception, details.stack);
    };

    log.config('App initialized (environment: $environment)');
  }
}
