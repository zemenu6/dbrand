// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OrderModel _$OrderModelFromJson(Map<String, dynamic> json) => OrderModel(
      id: json['id'] as String,
      orderNumber: json['order_number'] as String,
      userId: json['user_id'] as String,
      totalPrice: (json['total_price'] as num).toDouble(),
      status: json['status'] as String,
      orderDate: json['order_date'] as String,
      deliveryDate: json['delivery_date'] as String?,
      deliveryDays: (json['delivery_days'] as num).toInt(),
      items: (json['items'] as List<dynamic>)
          .map((e) => OrderItemModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$OrderModelToJson(OrderModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'order_number': instance.orderNumber,
      'user_id': instance.userId,
      'total_price': instance.totalPrice,
      'status': instance.status,
      'order_date': instance.orderDate,
      'delivery_date': instance.deliveryDate,
      'delivery_days': instance.deliveryDays,
      'items': instance.items,
    };

OrderItemModel _$OrderItemModelFromJson(Map<String, dynamic> json) =>
    OrderItemModel(
      shoeId: json['shoe_id'] as String,
      shoeName: json['shoe_name'] as String,
      shoeBrand: json['shoe_brand'] as String,
      size: (json['size'] as num).toInt(),
      quantity: (json['quantity'] as num).toInt(),
      price: (json['price'] as num).toDouble(),
      imageUrl: json['image_url'] as String?,
    );

Map<String, dynamic> _$OrderItemModelToJson(OrderItemModel instance) =>
    <String, dynamic>{
      'shoe_id': instance.shoeId,
      'shoe_name': instance.shoeName,
      'shoe_brand': instance.shoeBrand,
      'size': instance.size,
      'quantity': instance.quantity,
      'price': instance.price,
      'image_url': instance.imageUrl,
    };
