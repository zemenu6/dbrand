import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../data/models/auth_model.dart';

abstract class AuthRepository {
  Future<Either<Failure, AuthResponse>> login(String email, String password);
  Future<Either<Failure, AuthResponse>> signup(String name, String email, String password, {String? phone});
  Future<Either<Failure, void>> logout();
  Future<Either<Failure, bool>> isLoggedIn();
}