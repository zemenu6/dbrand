import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../../data/models/shoe_model.dart';
import '../../repositories/shoe_repository.dart';

class GetShoesUseCase implements UseCase<List<ShoeModel>, GetShoesParams> {
  final ShoeRepository repository;
  
  GetShoesUseCase(this.repository);
  
  @override
  Future<Either<Failure, List<ShoeModel>>> call(GetShoesParams params) async {
    return await repository.getShoes(
      brand: params.brand,
      minSize: params.minSize,
      maxSize: params.maxSize,
      minPrice: params.minPrice,
      maxPrice: params.maxPrice,
    );
  }
}

class GetShoesParams {
  final String? brand;
  final int? minSize;
  final int? maxSize;
  final double? minPrice;
  final double? maxPrice;
  
  const GetShoesParams({
    this.brand,
    this.minSize,
    this.maxSize,
    this.minPrice,
    this.maxPrice,
  });
}
