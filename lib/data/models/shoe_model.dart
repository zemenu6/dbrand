import 'package:json_annotation/json_annotation.dart';

part 'shoe_model.g.dart';

@JsonSerializable()
class ShoeModel {
  @JsonKey(name: 'id')
  final String id;
  
  @JsonKey(name: 'name')
  final String name;
  
  @JsonKey(name: 'brand')
  final String brand;
  
  @JsonKey(name: 'description')
  final String? description;
  
  @JsonKey(name: 'price')
  final double price;
  
  @JsonKey(name: 'image_url')
  final String? imageUrl;
  
  @JsonKey(name: 'sizes')
  final List<ShoeSizeModel> sizes;

  const ShoeModel({
    required this.id,
    required this.name,
    required this.brand,
    this.description,
    required this.price,
    this.imageUrl,
    required this.sizes,
  });

  factory ShoeModel.fromJson(Map<String, dynamic> json) => _$ShoeModelFromJson(json);
  Map<String, dynamic> toJson() => _$ShoeModelToJson(this);
}

@JsonSerializable()
class ShoeSizeModel {
  @JsonKey(name: 'size')
  final int size;
  
  @JsonKey(name: 'stock_count')
  final int stockCount;

  const ShoeSizeModel({
    required this.size,
    required this.stockCount,
  });

  factory ShoeSizeModel.fromJson(Map<String, dynamic> json) => _$ShoeSizeModelFromJson(json);
  Map<String, dynamic> toJson() => _$ShoeSizeModelToJson(this);
}
