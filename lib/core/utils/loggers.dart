import 'dart:developer' as developer;

import 'package:logging/logging.dart';

/// Detached local-only logger that never forwards records to the remote
/// logging pipeline.
///
/// Used by internal transport components such as `LoggerNetworkInvoker` to
/// prevent infinite logging loops.
final Logger appLocalLogger = AppLocalLogger._new().log;

final class AppLocalLogger {
  factory _new() {
    return _instance ??= AppLocalLogger._internal();
  }

  new _internal() {
    log = Logger.detached('AppLocal')..level = Level.ALL;
    log.onRecord.listen(_printRecord);
  }

  static AppLocalLogger? _instance;

  late final Logger log;

  static void _printRecord(LogRecord record) {
    developer.log(
      record.message,
      time: record.time,
      sequenceNumber: record.sequenceNumber,
      level: record.level.value,
      name: record.loggerName,
      error: record.error,
      stackTrace: record.stackTrace,
    );
  }
}
