part of 'shoe_bloc.dart';

abstract class ShoeEvent extends Equatable {
  const ShoeEvent();
  
  @override
  List<Object?> get props => [];
}

class LoadShoes extends ShoeEvent {
  final String? brand;
  final int? minSize;
  final int? maxSize;
  final double? minPrice;
  final double? maxPrice;
  
  const LoadShoes({
    this.brand,
    this.minSize,
    this.maxSize,
    this.minPrice,
    this.maxPrice,
  });
  
  @override
  List<Object?> get props => [brand, minSize, maxSize, minPrice, maxPrice];
}

class FilterShoes extends ShoeEvent {
  final String? brand;
  final int? minSize;
  final int? maxSize;
  final double? minPrice;
  final double? maxPrice;
  
  const FilterShoes({
    this.brand,
    this.minSize,
    this.maxSize,
    this.minPrice,
    this.maxPrice,
  });
  
  @override
  List<Object?> get props => [brand, minSize, maxSize, minPrice, maxPrice];
}
