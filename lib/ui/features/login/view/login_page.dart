import 'package:auto_route/auto_route.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_rule_example/ui/features/login/view/login_view.dart';

/// Composition-root page for the login screen.
///
/// `LoginCubit` is provided globally at `AppRoot`.
@RoutePage()
class LoginPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return const LoginView();
  }
}
