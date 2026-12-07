import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/i18n/strings.g.dart';

/// Single centralized mapping from domain [Failure]s to localized UI messages.
extension FailureToUiMessageX on Failure {
  String toUiMessage(Translations translations) {
    return switch (this) {
      NetworkFailure() => translations.errors.network,
      ApiFailure(:final statusCode) => translations.errors.api(
        statusCode: statusCode,
      ),
      ValidationFailure() => translations.errors.validation,
      AuthRevokedFailure() => translations.errors.authRevoked,
      UnknownFailure() => translations.errors.unknown,
    };
  }
}
