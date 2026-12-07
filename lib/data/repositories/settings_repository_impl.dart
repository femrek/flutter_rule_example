import 'package:flutter_remote_logging/flutter_remote_logging.dart';
import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/app_settings.dart';
import 'package:flutter_rule_example/domain/repositories/settings_repository.dart';
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persists [AppSettings] in [SharedPreferences].
@LazySingleton(as: SettingsRepository)
class SettingsRepositoryImpl
    with LoggerMixin<SettingsRepositoryImpl>
    implements SettingsRepository {
  new(this._preferences);

  static const _allowRemoteLoggingKey = 'settings_allow_remote_logging';

  final SharedPreferences _preferences;

  @override
  Future<Either<Failure, AppSettings>> getSettings() async {
    try {
      final allowRemoteLogging =
          _preferences.getBool(_allowRemoteLoggingKey) ?? false;
      log.fine(
        () => 'Loaded AppSettings(allowRemoteLogging: $allowRemoteLogging)',
      );
      return right(AppSettings(allowRemoteLogging: allowRemoteLogging));
    } on Object catch (e, s) {
      log.severe('Failed to read AppSettings from SharedPreferences', e, s);
      return left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> saveSettings(AppSettings settings) async {
    try {
      await _preferences.setBool(
        _allowRemoteLoggingKey,
        settings.allowRemoteLogging,
      );
      log.info(
        'Saved AppSettings(allowRemoteLogging: ${settings.allowRemoteLogging})',
      );
      return right(null);
    } on Object catch (e, s) {
      log.severe('Failed to save AppSettings to SharedPreferences', e, s);
      return left(UnknownFailure(e.toString()));
    }
  }
}
