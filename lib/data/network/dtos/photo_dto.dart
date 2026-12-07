import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/domain/models/photo.dart';
import 'package:json_annotation/json_annotation.dart';

part 'photo_dto.g.dart';

/// API response DTO for a JSONPlaceholder `/photos` item.
@JsonSerializable()
class PhotoDto {
  const new({
    required this.id,
    required this.albumId,
    required this.title,
    required this.url,
    required this.thumbnailUrl,
  });

  factory fromJson(Map<String, dynamic> json) => _$PhotoDtoFromJson(json);

  static const listFactory = JsonListSchemaFactory<PhotoDto>(PhotoDto.fromJson);

  final int id;
  final int albumId;
  final String title;
  final String url;
  final String thumbnailUrl;

  Map<String, dynamic> toJson() => _$PhotoDtoToJson(this);

  Photo toDomain() => Photo(
    id: id,
    albumId: albumId,
    title: title,
    url: url,
    thumbnailUrl: thumbnailUrl,
  );
}
