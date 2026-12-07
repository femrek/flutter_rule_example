import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/domain/models/album.dart';
import 'package:json_annotation/json_annotation.dart';

part 'album_dto.g.dart';

/// API response DTO for a JSONPlaceholder `/albums` item.
@JsonSerializable()
class AlbumDto {
  const new({required this.id, required this.userId, required this.title});

  factory fromJson(Map<String, dynamic> json) => _$AlbumDtoFromJson(json);

  static const listFactory = JsonListSchemaFactory<AlbumDto>(AlbumDto.fromJson);

  final int id;
  final int userId;
  final String title;

  Map<String, dynamic> toJson() => _$AlbumDtoToJson(this);

  Album toDomain() => Album(id: id, userId: userId, title: title);
}
