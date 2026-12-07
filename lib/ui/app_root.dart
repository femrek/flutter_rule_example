import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/routing/app_router.dart';
import 'package:flutter_rule_example/ui/core/bloc/login/login_cubit.dart';
import 'package:flutter_rule_example/ui/core/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Root application widget configuring global auth state, routing, theming,
/// and localization.
class AppRoot extends StatelessWidget {
  const new({required this.appRouter, required this.loginCubit, super.key});

  final AppRouter appRouter;
  final LoginCubit loginCubit;

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return BlocProvider<LoginCubit>.value(
      value: loginCubit,
      child: MaterialApp.router(
        title: translations.app.title,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        locale: TranslationProvider.of(context).flutterLocale,
        supportedLocales: AppLocaleUtils.supportedLocales,
        localizationsDelegates: GlobalMaterialLocalizations.delegates,
        routerConfig: appRouter.config(),
      ),
    );
  }
}
