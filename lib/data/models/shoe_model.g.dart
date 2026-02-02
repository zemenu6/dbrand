// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shoe_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShoeModel _$ShoeModelFromJson(Map<String, dynamic> json) => ShoeModel(
      id: json['id'] as String,
      name: json['name'] as String,
      brand: json['brand'] as String,
      description: json['description'] as String?,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['image_url'] as String?,
      sizes: (json['sizes'] as List<dynamic>)
          .map((e) => ShoeSizeModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ShoeModelToJson(ShoeModel instance) => <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'brand': instance.brand,
      'description': instance.description,
      'price': instance.price,
      'image_url': instance.imageUrl,
      'sizes': instance.sizes,
    };

ShoeSizeModel _$ShoeSizeModelFromJson(Map<String, dynamic> json) =>
    ShoeSizeModel(
      size: (json['size'] as num).toInt(),
      stockCount: (json['stock_count'] as num).toInt(),
    );

Map<String, dynamic> _$ShoeSizeModelToJson(ShoeSizeModel instance) =>
    <String, dynamic>{
      'size': instance.size,
      'stock_count': instance.stockCount,
    };
