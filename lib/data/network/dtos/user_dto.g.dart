// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserGeoDto _$UserGeoDtoFromJson(Map<String, dynamic> json) =>
    UserGeoDto(lat: json['lat'] as String, lng: json['lng'] as String);

Map<String, dynamic> _$UserGeoDtoToJson(UserGeoDto instance) =>
    <String, dynamic>{'lat': instance.lat, 'lng': instance.lng};

UserAddressDto _$UserAddressDtoFromJson(Map<String, dynamic> json) =>
    UserAddressDto(
      street: json['street'] as String,
      suite: json['suite'] as String,
      city: json['city'] as String,
      zipcode: json['zipcode'] as String,
      geo: UserGeoDto.fromJson(json['geo'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$UserAddressDtoToJson(UserAddressDto instance) =>
    <String, dynamic>{
      'street': instance.street,
      'suite': instance.suite,
      'city': instance.city,
      'zipcode': instance.zipcode,
      'geo': instance.geo,
    };

UserCompanyDto _$UserCompanyDtoFromJson(Map<String, dynamic> json) =>
    UserCompanyDto(
      name: json['name'] as String,
      catchPhrase: json['catchPhrase'] as String,
      bs: json['bs'] as String,
    );

Map<String, dynamic> _$UserCompanyDtoToJson(UserCompanyDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'catchPhrase': instance.catchPhrase,
      'bs': instance.bs,
    };

UserDto _$UserDtoFromJson(Map<String, dynamic> json) => UserDto(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  username: json['username'] as String,
  email: json['email'] as String,
  phone: json['phone'] as String,
  website: json['website'] as String,
  address: UserAddressDto.fromJson(json['address'] as Map<String, dynamic>),
  company: UserCompanyDto.fromJson(json['company'] as Map<String, dynamic>),
);

Map<String, dynamic> _$UserDtoToJson(UserDto instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'username': instance.username,
  'email': instance.email,
  'phone': instance.phone,
  'website': instance.website,
  'address': instance.address,
  'company': instance.company,
};
