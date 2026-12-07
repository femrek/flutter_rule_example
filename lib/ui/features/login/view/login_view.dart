import 'dart:async';

import 'package:auto_route/auto_route.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';
import 'package:flutter_rule_example/routing/app_router.gr.dart';
import 'package:flutter_rule_example/ui/core/bloc/login/login_cubit.dart';
import 'package:flutter_rule_example/ui/core/bloc/login/login_state.dart';
import 'package:flutter_rule_example/ui/core/error/failure_message_mapper.dart';
import 'package:flutter_rule_example/ui/core/theme/app_spacing.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation screen for user authentication.
class LoginView extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final translations = Translations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(translations.login.title)),
      body: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          switch (state) {
            case LoginAuthenticated():
              unawaited(context.router.replaceAll([const HomeRoute()]));
            case LoginFailure(:final failure):
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(failure.toUiMessage(translations))),
              );
            case LoginInitial() || LoginLoading():
              break;
          }
        },
        builder: (context, state) {
          final isLoading = state is LoginLoading;
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    enabled: !isLoading,
                    decoration: InputDecoration(
                      labelText: translations.login.emailLabel,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    enabled: !isLoading,
                    decoration: InputDecoration(
                      labelText: translations.login.passwordLabel,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  SizedBox(
                    height: AppSpacing.minTapTarget,
                    child: FilledButton(
                      onPressed: isLoading ? null : _onSubmit,
                      child: isLoading
                          ? const SizedBox.square(
                              dimension: AppSpacing.lg,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : Text(translations.login.submitButton),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _onSubmit() {
    unawaited(
      context.read<LoginCubit>().login(
        email: _emailController.text,
        password: _passwordController.text,
      ),
    );
  }
}
