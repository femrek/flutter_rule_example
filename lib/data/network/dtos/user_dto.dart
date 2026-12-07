import 'package:flutter_rule_example/data/network/dtos/json_list_dto.dart';
import 'package:flutter_rule_example/domain/models/user.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_dto.g.dart';

/// API response DTO for nested `geo` coordinates on `/users`.
@JsonSerializable()
class UserGeoDto {
  const new({required this.lat, required this.lng});

  factory fromJson(Map<String, dynamic> json) => _$UserGeoDtoFromJson(json);

  final String lat;
  final String lng;

  Map<String, dynamic> toJson() => _$UserGeoDtoToJson(this);

  UserGeo toDomain() => UserGeo(lat: lat, lng: lng);
}

/// API response DTO for nested `address` on `/users`.
@JsonSerializable()
class UserAddressDto {
  const new({
    required this.street,
    required this.suite,
    required this.city,
    required this.zipcode,
    required this.geo,
  });

  factory fromJson(Map<String, dynamic> json) => _$UserAddressDtoFromJson(json);

  final String street;
  final String suite;
  final String city;
  final String zipcode;
  final UserGeoDto geo;

  Map<String, dynamic> toJson() => _$UserAddressDtoToJson(this);

  UserAddress toDomain() => UserAddress(
    street: street,
    suite: suite,
    city: city,
    zipcode: zipcode,
    geo: geo.toDomain(),
  );
}

/// API response DTO for nested `company` on `/users`.
@JsonSerializable()
class UserCompanyDto {
  const new({required this.name, required this.catchPhrase, required this.bs});

  factory fromJson(Map<String, dynamic> json) => _$UserCompanyDtoFromJson(json);

  final String name;
  final String catchPhrase;
  final String bs;

  Map<String, dynamic> toJson() => _$UserCompanyDtoToJson(this);

  UserCompany toDomain() =>
      UserCompany(name: name, catchPhrase: catchPhrase, bs: bs);
}

/// API response DTO for a JSONPlaceholder `/users` item.
@JsonSerializable()
class UserDto {
  const new({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.address,
    required this.company,
  });

  factory fromJson(Map<String, dynamic> json) => _$UserDtoFromJson(json);

  static const listFactory = JsonListSchemaFactory<UserDto>(UserDto.fromJson);

  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final UserAddressDto address;
  final UserCompanyDto company;

  Map<String, dynamic> toJson() => _$UserDtoToJson(this);

  User toDomain() => User(
    id: id,
    name: name,
    username: username,
    email: email,
    phone: phone,
    website: website,
    address: address.toDomain(),
    company: company.toDomain(),
  );
}
