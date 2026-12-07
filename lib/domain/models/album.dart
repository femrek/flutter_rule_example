import 'package:freezed_annotation/freezed_annotation.dart';

part 'album.freezed.dart';

/// Domain entity representing a JSONPlaceholder album.
@freezed
abstract class Album with _$Album {
  const factory({required int id, required int userId, required String title}) =
      _Album;
}
