import 'package:flutter_rule_example/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:remote_logging/remote_logging.dart';

/// Exposes a reactive stream of authentication state changes.
@injectable
class WatchAuthStateUseCase with LoggerMixin<WatchAuthStateUseCase> {
  new(this._authRepository);

  final AuthRepository _authRepository;

  Stream<bool> call() {
    log.fine('Subscribing to auth state changes');
    return _authRepository.authStateChanges;
  }
}
