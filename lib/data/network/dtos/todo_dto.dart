import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/domain/models/todo.dart';
import 'package:json_annotation/json_annotation.dart';

part 'todo_dto.g.dart';

/// API response DTO for a JSONPlaceholder `/todos` item.
@JsonSerializable()
class TodoDto {
  const new({
    required this.id,
    required this.userId,
    required this.title,
    required this.completed,
  });

  factory fromJson(Map<String, dynamic> json) => _$TodoDtoFromJson(json);

  static const listFactory = JsonListSchemaFactory<TodoDto>(TodoDto.fromJson);

  final int id;
  final int userId;
  final String title;
  final bool completed;

  Map<String, dynamic> toJson() => _$TodoDtoToJson(this);

  Todo toDomain() =>
      Todo(id: id, userId: userId, title: title, completed: completed);
}
