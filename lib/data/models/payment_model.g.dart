// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PaymentModel _$PaymentModelFromJson(Map<String, dynamic> json) => PaymentModel(
      id: json['id'] as String,
      orderId: json['order_id'] as String,
      paymentReference: json['payment_reference'] as String,
      amount: (json['amount'] as num).toDouble(),
      status: json['status'] as String,
      paymentMethod: json['payment_method'] as String,
      paymentDate: json['payment_date'] as String?,
      createdDate: json['created_date'] as String,
    );

Map<String, dynamic> _$PaymentModelToJson(PaymentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_id': instance.orderId,
      'payment_reference': instance.paymentReference,
      'amount': instance.amount,
      'status': instance.status,
      'payment_method': instance.paymentMethod,
      'payment_date': instance.paymentDate,
      'created_date': instance.createdDate,
    };

PaymentMethodModel _$PaymentMethodModelFromJson(Map<String, dynamic> json) =>
    PaymentMethodModel(
      id: json['id'] as String,
      type: json['type'] as String,
      name: json['name'] as String,
      lastFour: json['last_four'] as String?,
      expiryMonth: (json['expiry_month'] as num?)?.toInt(),
      expiryYear: (json['expiry_year'] as num?)?.toInt(),
      isDefault: json['is_default'] as bool,
    );

Map<String, dynamic> _$PaymentMethodModelToJson(PaymentMethodModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'name': instance.name,
      'last_four': instance.lastFour,
      'expiry_month': instance.expiryMonth,
      'expiry_year': instance.expiryYear,
      'is_default': instance.isDefault,
    };
