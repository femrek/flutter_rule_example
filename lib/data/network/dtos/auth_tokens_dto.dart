import 'package:dart_network_layer_core/dart_network_layer_core.dart';
import 'package:flutter_rule_example/data/network/dtos/jwt_token.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_tokens_dto.g.dart';

/// API response DTO containing JWT access and refresh tokens.
@JsonSerializable()
class AuthTokensDto extends Schema {
  const new({required this.accessToken, required this.refreshToken});

  factory fromJson(Map<String, dynamic> json) => _$AuthTokensDtoFromJson(json);

  static const factory = _AuthTokensDtoFactory();

  @JsonKey(name: 'access_token')
  final String accessToken;

  @JsonKey(name: 'refresh_token')
  final String refreshToken;

  Map<String, dynamic> toJson() => _$AuthTokensDtoToJson(this);

  JwtToken toJwtToken() =>
      JwtToken(accessToken: accessToken, refreshToken: refreshToken);

  @override
  String toLogString() => 'AuthTokensDto(accessToken: ***, refreshToken: ***)';
}

class _AuthTokensDtoFactory extends JsonSchemaFactory<AuthTokensDto> {
  const new();

  @override
  AuthTokensDto fromJson(dynamic json) {
    return AuthTokensDto.fromJson(json as Map<String, dynamic>);
  }
}
