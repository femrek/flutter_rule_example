import 'package:auto_route/auto_route.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/domain/use_cases/auth/check_local_auth_status_use_case.dart';
import 'package:flutter_rule_example/routing/app_router.gr.dart';
import 'package:injectable/injectable.dart';

/// Route guard verifying local auth state before allowing protected routes.
@singleton
class AuthGuard extends AutoRouteGuard with LoggerMixin<AuthGuard> {
  new(this._checkLocalAuthStatusUseCase);

  final CheckLocalAuthStatusUseCase _checkLocalAuthStatusUseCase;

  @override
  Future<void> onNavigation(
    NavigationResolver resolver,
    StackRouter router,
  ) async {
    log.fine(() => 'Evaluating navigation to ${resolver.route.name}');
    if (await _checkLocalAuthStatusUseCase()) {
      log.info(
        'User locally authenticated, proceeding to ${resolver.route.name}',
      );
      resolver.next();
    } else {
      log.info('User unauthenticated locally, redirecting to LoginRoute');
      await router.push(const LoginRoute());
      resolver.next(false);
    }
  }
}
