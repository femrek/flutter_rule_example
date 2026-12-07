import 'package:freezed_annotation/freezed_annotation.dart';

part 'todo.freezed.dart';

/// Domain entity representing a JSONPlaceholder todo item.
@freezed
abstract class Todo with _$Todo {
  const factory({
    required int id,
    required int userId,
    required String title,
    required bool completed,
  }) = _Todo;
}
