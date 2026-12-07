import 'package:freezed_annotation/freezed_annotation.dart';

part 'post.freezed.dart';

/// Domain entity representing a JSONPlaceholder post.
@freezed
abstract class Post with _$Post {
  const factory({
    required int id,
    required int userId,
    required String title,
    required String body,
  }) = _Post;
}
