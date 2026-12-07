import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:remote_logging/remote_logging.dart';

/// Logs out the current user and clears persisted auth tokens.
@injectable
class LogoutUseCase with LoggerMixin<LogoutUseCase> {
  new(this._authRepository);

  final AuthRepository _authRepository;

  Future<Either<Failure, void>> call() {
    log.info('Executing LogoutUseCase');
    return _authRepository.logout();
  }
}
