/// Contract for managing the application's local and remote logging pipeline.
abstract class LoggingRepository {
  /// Switches between remote log forwarding and local-only console logging.
  Future<void> setRemoteLoggingEnabled({required bool allowRemoteLogging});
}
