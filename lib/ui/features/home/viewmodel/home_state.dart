import 'package:flutter_rule_example/core/error/failure.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_state.freezed.dart';

/// Immutable UI state for the Home feature.
@freezed
sealed class HomeState with _$HomeState {
  const factory initial() = HomeInitial;
  const factory loading() = HomeLoading;
  const factory loaded() = HomeLoaded;
  const factory failure(Failure failure) = HomeFailure;
}
