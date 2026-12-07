import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';

/// Geographic coordinates for a [UserAddress].
@freezed
abstract class UserGeo with _$UserGeo {
  const factory({required String lat, required String lng}) = _UserGeo;
}

/// Mailing address for a [User].
@freezed
abstract class UserAddress with _$UserAddress {
  const factory({
    required String street,
    required String suite,
    required String city,
    required String zipcode,
    required UserGeo geo,
  }) = _UserAddress;
}

/// Company details associated with a [User].
@freezed
abstract class UserCompany with _$UserCompany {
  const factory({
    required String name,
    required String catchPhrase,
    required String bs,
  }) = _UserCompany;
}

/// Domain entity representing a JSONPlaceholder user.
@freezed
abstract class User with _$User {
  const factory({
    required int id,
    required String name,
    required String username,
    required String email,
    required String phone,
    required String website,
    required UserAddress address,
    required UserCompany company,
  }) = _User;
}
