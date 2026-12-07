import 'package:dart_network_layer_core/dart_network_layer_core.dart';

/// Network command for invalidating the current session on the server.
class LogoutCommand extends RequestCommand<IgnoredSchema> {
  @override
  HttpRequestMethod get method => HttpRequestMethod.post;

  @override
  String get path => '/auth/logout';

  @override
  SchemaFactory<IgnoredSchema> get defaultResponseFactory =>
      IgnoredSchema.factory;

  @override
  SchemaFactory get defaultErrorResponseFactory => IgnoredSchema.factory;
}
