import 'package:flutter_rule_example/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:remote_logging/remote_logging.dart';

/// Validates the user's JWT session at startup, refreshing expired tokens.
@injectable
class CheckAuthSessionStatusUseCase
    with LoggerMixin<CheckAuthSessionStatusUseCase> {
  new(this._authRepository);

  final AuthRepository _authRepository;

  Future<bool> call() async {
    log.info('Checking authentication session status');
    final isAuthenticated = await _authRepository.isSessionAuthenticated;
    log.info('Session authentication status: $isAuthenticated');
    return isAuthenticated;
  }
}
