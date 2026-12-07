import 'package:freezed_annotation/freezed_annotation.dart';

part 'comment.freezed.dart';

/// Domain entity representing a JSONPlaceholder comment.
@freezed
abstract class Comment with _$Comment {
  const factory({
    required int id,
    required int postId,
    required String name,
    required String email,
    required String body,
  }) = _Comment;
}
