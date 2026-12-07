import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/domain/models/comment.dart';
import 'package:json_annotation/json_annotation.dart';

part 'comment_dto.g.dart';

/// API response DTO for a JSONPlaceholder `/comments` item.
@JsonSerializable()
class CommentDto {
  const new({
    required this.id,
    required this.postId,
    required this.name,
    required this.email,
    required this.body,
  });

  factory fromJson(Map<String, dynamic> json) => _$CommentDtoFromJson(json);

  static const listFactory = JsonListSchemaFactory<CommentDto>(
    CommentDto.fromJson,
  );

  final int id;
  final int postId;
  final String name;
  final String email;
  final String body;

  Map<String, dynamic> toJson() => _$CommentDtoToJson(this);

  Comment toDomain() =>
      Comment(id: id, postId: postId, name: name, email: email, body: body);
}
