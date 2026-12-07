/// Abstract environment configuration contract bound via DI.
abstract class AppEnv {
  /// Base URL for the primary backend API.
  String get apiBaseUrl;

  /// Base gateway URL for remote log ingestion.
  String get loggerServerUrl;

  /// Channel identifier for grouping logs on the remote logging server.
  String get loggerChannel;
}
