import 'package:freezed_annotation/freezed_annotation.dart';

part 'photo.freezed.dart';

/// Domain entity representing a JSONPlaceholder photo.
@freezed
abstract class Photo with _$Photo {
  const factory({
    required int id,
    required int albumId,
    required String title,
    required String url,
    required String thumbnailUrl,
  }) = _Photo;
}
