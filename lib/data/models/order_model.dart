import 'package:json_annotation/json_annotation.dart';

part 'order_model.g.dart';

@JsonSerializable()
class OrderModel {
  @JsonKey(name: 'id')
  final String id;
  
  @JsonKey(name: 'order_number')
  final String orderNumber;
  
  @JsonKey(name: 'user_id')
  final String userId;
  
  @JsonKey(name: 'total_price')
  final double totalPrice;
  
  @JsonKey(name: 'status')
  final String status;
  
  @JsonKey(name: 'order_date')
  final String orderDate;
  
  @JsonKey(name: 'delivery_date')
  final String? deliveryDate;
  
  @JsonKey(name: 'delivery_days')
  final int deliveryDays;
  
  @JsonKey(name: 'items')
  final List<OrderItemModel> items;

  const OrderModel({
    required this.id,
    required this.orderNumber,
    required this.userId,
    required this.totalPrice,
    required this.status,
    required this.orderDate,
    this.deliveryDate,
    required this.deliveryDays,
    required this.items,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);
  Map<String, dynamic> toJson() => _$OrderModelToJson(this);
}

@JsonSerializable()
class OrderItemModel {
  @JsonKey(name: 'shoe_id')
  final String shoeId;
  
  @JsonKey(name: 'shoe_name')
  final String shoeName;
  
  @JsonKey(name: 'shoe_brand')
  final String shoeBrand;
  
  @JsonKey(name: 'size')
  final int size;
  
  @JsonKey(name: 'quantity')
  final int quantity;
  
  @JsonKey(name: 'price')
  final double price;
  
  @JsonKey(name: 'image_url')
  final String? imageUrl;

  const OrderItemModel({
    required this.shoeId,
    required this.shoeName,
    required this.shoeBrand,
    required this.size,
    required this.quantity,
    required this.price,
    this.imageUrl,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) => _$OrderItemModelFromJson(json);
  Map<String, dynamic> toJson() => _$OrderItemModelToJson(this);
}
