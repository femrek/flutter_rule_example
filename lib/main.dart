import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/config/app_init.dart';
import 'package:flutter_rule_example/di/injection.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/routing/app_router.dart';
import 'package:flutter_rule_example/ui/app_root.dart';
import 'package:flutter_rule_example/ui/core/bloc/login/login_cubit.dart';
import 'package:injectable/injectable.dart';

void main() {
  unawaited(
    runZonedGuarded(
      () async {
        WidgetsFlutterBinding.ensureInitialized();
        await LocaleSettings.useDeviceLocale();
        await AppInit().init(environment: _resolveEnvironment());

        final loginCubit = getIt<LoginCubit>();
        unawaited(loginCubit.checkAuthStatus());

        runApp(
          TranslationProvider(
            child: AppRoot(
              appRouter: getIt<AppRouter>(),
              loginCubit: loginCubit,
            ),
          ),
        );
      },
      (error, stackTrace) {
        Logger('main')
            .severe('Uncaught error in runZonedGuarded', error, stackTrace);
      },
    ),
  );
}

String _resolveEnvironment() {
  const env = String.fromEnvironment('APP_ENV', defaultValue: Environment.dev);
  return env == Environment.prod ? Environment.prod : Environment.dev;
}
