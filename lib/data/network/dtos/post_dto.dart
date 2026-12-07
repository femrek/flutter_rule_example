import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/domain/models/post.dart';
import 'package:json_annotation/json_annotation.dart';

part 'post_dto.g.dart';

/// API response DTO for a JSONPlaceholder `/posts` item.
@JsonSerializable()
class PostDto {
  const new({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });

  factory fromJson(Map<String, dynamic> json) => _$PostDtoFromJson(json);

  static const listFactory = JsonListSchemaFactory<PostDto>(PostDto.fromJson);

  final int id;
  final int userId;
  final String title;
  final String body;

  Map<String, dynamic> toJson() => _$PostDtoToJson(this);

  Post toDomain() => Post(id: id, userId: userId, title: title, body: body);
}
