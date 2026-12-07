import 'package:flutter_rule_example/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:remote_logging/remote_logging.dart';

/// Checks whether a local auth token is present without making a network call.
@injectable
class CheckLocalAuthStatusUseCase
    with LoggerMixin<CheckLocalAuthStatusUseCase> {
  new(this._authRepository);

  final AuthRepository _authRepository;

  Future<bool> call() async {
    log.fine('Checking local authentication status');
    final isAuthenticated = await _authRepository.isLocallyAuthenticated;
    log.fine(() => 'Local authentication status: $isAuthenticated');
    return isAuthenticated;
  }
}
