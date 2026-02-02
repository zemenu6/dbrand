// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CartModel _$CartModelFromJson(Map<String, dynamic> json) => CartModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => CartItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalPrice: (json['total_price'] as num).toDouble(),
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String,
    );

Map<String, dynamic> _$CartModelToJson(CartModel instance) => <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'items': instance.items,
      'total_price': instance.totalPrice,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
    };

CartItemModel _$CartItemModelFromJson(Map<String, dynamic> json) =>
    CartItemModel(
      id: json['id'] as String,
      shoeId: json['shoe_id'] as String,
      shoe: json['shoe'] == null
          ? null
          : ShoeModel.fromJson(json['shoe'] as Map<String, dynamic>),
      size: (json['size'] as num).toInt(),
      quantity: (json['quantity'] as num).toInt(),
      price: (json['price'] as num).toDouble(),
      totalPrice: (json['total_price'] as num).toDouble(),
    );

Map<String, dynamic> _$CartItemModelToJson(CartItemModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'shoe_id': instance.shoeId,
      'shoe': instance.shoe,
      'size': instance.size,
      'quantity': instance.quantity,
      'price': instance.price,
      'total_price': instance.totalPrice,
    };
