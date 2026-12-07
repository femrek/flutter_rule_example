import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for JWT authentication flows and reactive session state.
abstract class AuthRepository {
  /// Authenticates the user with [email] and [password] and persists tokens.
  Future<Either<Failure, void>> login({
    required String email,
    required String password,
  });

  /// Ends the current session and clears stored tokens.
  Future<Either<Failure, void>> logout();

  /// Fast, offline-friendly check verifying whether a stored token exists.
  Future<bool> get isLocallyAuthenticated;

  /// Validates the active JWT session and proactively refreshes if expired.
  Future<bool> get isSessionAuthenticated;

  /// Refreshes the access token using the stored refresh token.
  Future<Either<Failure, void>> refreshSession();

  /// Emits `true` when authenticated and `false` when unauthenticated/revoked.
  Stream<bool> get authStateChanges;
}
