import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'login_state.freezed.dart';

/// Immutable global authentication state managed by `LoginCubit`.
@freezed
sealed class LoginState with _$LoginState {
  const factory initial() = LoginInitial;
  const factory loading() = LoginLoading;
  const factory authenticated() = LoginAuthenticated;
  const factory failure(Failure failure) = LoginFailure;
}
