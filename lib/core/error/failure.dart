/// Base sealed failure contract shared across Data, Domain, and UI layers.
sealed class Failure implements Exception {
  const new(this.message);

  final String message;
}

/// Failure caused by network connectivity, timeouts, or transport errors.
final class NetworkFailure extends Failure {
  const new(super.message);
}

/// Failure returned by the remote API with a non-success HTTP status code.
final class ApiFailure extends Failure {
  const new({required this.statusCode, this.raw})
    : super('Request failed with status $statusCode');

  final int statusCode;
  final Object? raw;
}

/// Failure caused by invalid user or domain input.
final class ValidationFailure extends Failure {
  const new(super.message);
}

/// Failure indicating the server permanently revoked the user's session.
final class AuthRevokedFailure extends Failure {
  const new([super.message = 'Authentication session revoked']);
}

/// Fallback failure for unexpected errors.
final class UnknownFailure extends Failure {
  const new(super.message);
}
