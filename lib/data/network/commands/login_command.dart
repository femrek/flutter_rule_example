import 'package:dart_network_layer_core/dart_network_layer_core.dart';
import 'package:flutter_rule_example/data/network/dtos/auth_tokens_dto.dart';

/// Request payload for `POST /auth/login`.
class LoginRequestSchema extends JsonRequestSchema {
  const new({required this.email, required this.password});

  final String email;
  final String password;

  @override
  Map<String, dynamic> toJsonPayload() => {
    'email': email,
    'password': password,
  };

  @override
  String toLogString() => 'LoginRequestSchema(email: $email, password: ***)';
}

/// Network command for authenticating with email and password.
class LoginCommand extends RequestCommand<AuthTokensDto> {
  new({required String email, required String password})
    : _payload = LoginRequestSchema(email: email, password: password);

  final LoginRequestSchema _payload;

  @override
  HttpRequestMethod get method => HttpRequestMethod.post;

  @override
  String get path => '/auth/login';

  @override
  RequestSchema get payload => _payload;

  @override
  SchemaFactory<AuthTokensDto> get defaultResponseFactory =>
      AuthTokensDto.factory;

  @override
  SchemaFactory get defaultErrorResponseFactory => AnyDataSchema.factory;
}
