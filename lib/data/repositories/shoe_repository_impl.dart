import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../data/datasources/shoe_remote_datasource.dart';
import '../../data/models/shoe_model.dart';
import '../../domain/repositories/shoe_repository.dart';

class ShoeRepositoryImpl implements ShoeRepository {
  final ShoeRemoteDataSource remoteDataSource;
  
  ShoeRepositoryImpl(this.remoteDataSource);
  
  @override
  Future<Either<Failure, List<ShoeModel>>> getShoes({
    String? brand,
    int? minSize,
    int? maxSize,
    double? minPrice,
    double? maxPrice,
  }) async {
    try {
      final shoes = await remoteDataSource.getShoes(
        brand: brand,
        minSize: minSize,
        maxSize: maxSize,
        minPrice: minPrice,
        maxPrice: maxPrice,
      );
      return Right(shoes);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
  
  @override
  Future<Either<Failure, ShoeModel>> getShoeById(String id) async {
    try {
      final shoe = await remoteDataSource.getShoeById(id);
      return Right(shoe);
    } on Failure catch (failure) {
      return Left(failure);
    } catch (e) {
      return Left(ServerFailure('Unexpected error: $e'));
    }
  }
}
