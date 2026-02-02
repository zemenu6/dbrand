import 'package:dartz/dartz.dart';
import '../../core/errors/failures.dart';
import '../../data/datasources/auth_local_datasource.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/models/auth_model.dart';
import '../../data/models/user_model.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  
  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });
  
  @override
  Future<Either<Failure, AuthResponse>> login(String email, String password) async {
    try {
      final loginRequest = LoginRequest(email: email, password: password);
      final authResponse = await remoteDataSource.login(loginRequest);
      
      // Save token and user info locally
      await localDataSource.saveToken(authResponse.token);
      await localDataSource.saveUser(UserModel(
        id: '', // Will be populated when needed
        name: authResponse.name,
        email: authResponse.email,
        role: authResponse.role,
      ));
      
      return Right(authResponse);
    } catch (e) {
      return Left(ServerFailure('Login failed: $e'));
    }
  }
  
  @override
  Future<Either<Failure, AuthResponse>> signup(String name, String email, String password, {String? phone}) async {
    try {
      final signupRequest = SignupRequest(
        name: name,
        email: email,
        password: password,
        phone: phone,
      );
      final authResponse = await remoteDataSource.signup(signupRequest);
      
      // Save token and user info locally
      await localDataSource.saveToken(authResponse.token);
      await localDataSource.saveUser(UserModel(
        id: '', // Will be populated when needed
        name: authResponse.name,
        email: authResponse.email,
        role: authResponse.role,
      ));
      
      return Right(authResponse);
    } catch (e) {
      return Left(ServerFailure('Signup failed: $e'));
    }
  }
  
  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await localDataSource.clearAuthData();
      return const Right(null);
    } catch (e) {
      return Left(CacheFailure('Failed to logout: $e'));
    }
  }
  
  @override
  Future<Either<Failure, bool>> isLoggedIn() async {
    try {
      final isLoggedIn = await localDataSource.isLoggedIn();
      return Right(isLoggedIn);
    } catch (e) {
      return Left(CacheFailure('Failed to check login status: $e'));
    }
  }
}
