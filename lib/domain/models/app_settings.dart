import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_settings.freezed.dart';

/// Persisted application-level user preferences.
@freezed
abstract class AppSettings with _$AppSettings {
  const factory({@Default(false) bool allowRemoteLogging}) = _AppSettings;
}
