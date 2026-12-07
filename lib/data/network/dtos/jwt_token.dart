import 'package:flutter/foundation.dart';

/// Immutable JWT token pair stored by `SecureTokenStorage` and `Fresh`.
@immutable
class JwtToken {
  const new({required this.accessToken, required this.refreshToken});

  final String accessToken;
  final String refreshToken;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is JwtToken &&
        other.accessToken == accessToken &&
        other.refreshToken == refreshToken;
  }

  @override
  int get hashCode => Object.hash(accessToken, refreshToken);
}
