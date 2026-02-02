import 'package:json_annotation/json_annotation.dart';

part 'address_model.g.dart';

@JsonSerializable()
class AddressModel {
  @JsonKey(name: 'id')
  final String id;

  @JsonKey(name: 'user_id')
  final String userId;

  @JsonKey(name: 'type')
  final String type;

  @JsonKey(name: 'street_address')
  final String streetAddress;

  @JsonKey(name: 'city')
  final String city;

  @JsonKey(name: 'state')
  final String state;

  @JsonKey(name: 'postal_code')
  final String postalCode;

  @JsonKey(name: 'country')
  final String country;

  @JsonKey(name: 'is_default')
  final bool isDefault;

  const AddressModel({
    required this.id,
    required this.userId,
    required this.type,
    required this.streetAddress,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    required this.isDefault,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) =>
      _$AddressModelFromJson(json);
  Map<String, dynamic> toJson() => _$AddressModelToJson(this);

  String get fullAddress {
    return '$streetAddress, $city, $state $postalCode, $country';
  }
}

enum AddressType {
  shipping('SHIPPING'),
  billing('BILLING'),
  both('BOTH');

  const AddressType(this.value);
  final String value;

  static AddressType fromString(String value) {
    return AddressType.values.firstWhere(
      (type) => type.value.toUpperCase() == value.toUpperCase(),
      orElse: () => AddressType.shipping,
    );
  }
}
