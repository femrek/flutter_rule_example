import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:flutter_rule_example/domain/models/app_settings.dart';
import 'package:fpdart/fpdart.dart';

/// Contract for reading and persisting application settings.
abstract class SettingsRepository {
  /// Loads the persisted [AppSettings].
  Future<Either<Failure, AppSettings>> getSettings();

  /// Saves the updated [settings].
  Future<Either<Failure, void>> saveSettings(AppSettings settings);
}
