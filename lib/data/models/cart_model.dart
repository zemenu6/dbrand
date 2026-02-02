import 'package:json_annotation/json_annotation.dart';
import 'shoe_model.dart';

part 'cart_model.g.dart';

@JsonSerializable()
class CartModel {
  @JsonKey(name: 'id')
  final String id;
  
  @JsonKey(name: 'user_id')
  final String userId;
  
  @JsonKey(name: 'items')
  final List<CartItemModel> items;
  
  @JsonKey(name: 'total_price')
  final double totalPrice;
  
  @JsonKey(name: 'created_at')
  final String createdAt;
  
  @JsonKey(name: 'updated_at')
  final String updatedAt;

  const CartModel({
    required this.id,
    required this.userId,
    required this.items,
    required this.totalPrice,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) => _$CartModelFromJson(json);
  Map<String, dynamic> toJson() => _$CartModelToJson(this);
  
  CartModel copyWith({
    String? id,
    String? userId,
    List<CartItemModel>? items,
    double? totalPrice,
    String? createdAt,
    String? updatedAt,
  }) {
    return CartModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      totalPrice: totalPrice ?? this.totalPrice,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

@JsonSerializable()
class CartItemModel {
  @JsonKey(name: 'id')
  final String id;
  
  @JsonKey(name: 'shoe_id')
  final String shoeId;
  
  @JsonKey(name: 'shoe')
  final ShoeModel? shoe;
  
  @JsonKey(name: 'size')
  final int size;
  
  @JsonKey(name: 'quantity')
  final int quantity;
  
  @JsonKey(name: 'price')
  final double price;
  
  @JsonKey(name: 'total_price')
  final double totalPrice;

  const CartItemModel({
    required this.id,
    required this.shoeId,
    this.shoe,
    required this.size,
    required this.quantity,
    required this.price,
    required this.totalPrice,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) => _$CartItemModelFromJson(json);
  Map<String, dynamic> toJson() => _$CartItemModelToJson(this);
  
  CartItemModel copyWith({
    String? id,
    String? shoeId,
    ShoeModel? shoe,
    int? size,
    int? quantity,
    double? price,
    double? totalPrice,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      shoeId: shoeId ?? this.shoeId,
      shoe: shoe ?? this.shoe,
      size: size ?? this.size,
      quantity: quantity ?? this.quantity,
      price: price ?? this.price,
      totalPrice: totalPrice ?? this.totalPrice,
    );
  }
}
