import 'package:json_annotation/json_annotation.dart';

part 'payment_model.g.dart';

@JsonSerializable()
class PaymentModel {
  @JsonKey(name: 'id')
  final String id;
  
  @JsonKey(name: 'order_id')
  final String orderId;
  
  @JsonKey(name: 'payment_reference')
  final String paymentReference;
  
  @JsonKey(name: 'amount')
  final double amount;
  
  @JsonKey(name: 'status')
  final String status;
  
  @JsonKey(name: 'payment_method')
  final String paymentMethod;
  
  @JsonKey(name: 'payment_date')
  final String? paymentDate;
  
  @JsonKey(name: 'created_date')
  final String createdDate;

  const PaymentModel({
    required this.id,
    required this.orderId,
    required this.paymentReference,
    required this.amount,
    required this.status,
    required this.paymentMethod,
    this.paymentDate,
    required this.createdDate,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) => _$PaymentModelFromJson(json);
  Map<String, dynamic> toJson() => _$PaymentModelToJson(this);
}

@JsonSerializable()
class PaymentMethodModel {
  @JsonKey(name: 'id')
  final String id;
  
  @JsonKey(name: 'type')
  final String type;
  
  @JsonKey(name: 'name')
  final String name;
  
  @JsonKey(name: 'last_four')
  final String? lastFour;
  
  @JsonKey(name: 'expiry_month')
  final int? expiryMonth;
  
  @JsonKey(name: 'expiry_year')
  final int? expiryYear;
  
  @JsonKey(name: 'is_default')
  final bool isDefault;

  const PaymentMethodModel({
    required this.id,
    required this.type,
    required this.name,
    this.lastFour,
    this.expiryMonth,
    this.expiryYear,
    required this.isDefault,
  });

  factory PaymentMethodModel.fromJson(Map<String, dynamic> json) => _$PaymentMethodModelFromJson(json);
  Map<String, dynamic> toJson() => _$PaymentMethodModelToJson(this);
}

enum PaymentStatus {
  pending('PENDING'),
  processing('PROCESSING'),
  completed('COMPLETED'),
  failed('FAILED'),
  cancelled('CANCELLED');

  const PaymentStatus(this.value);
  final String value;

  static PaymentStatus fromString(String value) {
    return PaymentStatus.values.firstWhere(
      (status) => status.value == value,
      orElse: () => PaymentStatus.pending,
    );
  }
}

enum PaymentType {
  creditCard('CREDIT_CARD'),
  debitCard('DEBIT_CARD'),
  paypal('PAYPAL'),
  bankTransfer('BANK_TRANSFER');

  const PaymentType(this.value);
  final String value;

  static PaymentType fromString(String value) {
    return PaymentType.values.firstWhere(
      (type) => type.value == value,
      orElse: () => PaymentType.creditCard,
    );
  }
}
