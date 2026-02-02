import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../data/models/shoe_model.dart';

abstract class ShoeRepository {
  Future<Either<Failure, List<ShoeModel>>> getShoes({
    String? brand,
    int? minSize,
    int? maxSize,
    double? minPrice,
    double? maxPrice,
  });
  
  Future<Either<Failure, ShoeModel>> getShoeById(String id);
}
