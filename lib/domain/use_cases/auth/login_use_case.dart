import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/repositories/auth_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:remote_logging/remote_logging.dart';

/// Signs in a user with email and password credentials.
@injectable
class LoginUseCase with LoggerMixin<LoginUseCase> {
  new(this._authRepository);

  final AuthRepository _authRepository;

  Future<Either<Failure, void>> call({
    required String email,
    required String password,
  }) async {
    log.info('Executing LoginUseCase');
    if (email.trim().isEmpty || password.isEmpty) {
      log.warning('Login validation failed: empty credentials');
      return left(const ValidationFailure('Email and password are required'));
    }
    return await _authRepository.login(email: email.trim(), password: password);
  }
}
