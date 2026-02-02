import 'package:dartz/dartz.dart';
import '../../../core/errors/failures.dart';
import '../../../core/usecases/usecase.dart';
import '../../../data/models/auth_model.dart';
import '../../repositories/auth_repository.dart';

class SignupUseCase implements UseCase<AuthResponse, SignupParams> {
  final AuthRepository repository;
  
  SignupUseCase(this.repository);
  
  @override
  Future<Either<Failure, AuthResponse>> call(SignupParams params) async {
    return await repository.signup(
      params.name,
      params.email,
      params.password,
      phone: params.phone,
    );
  }
}

class SignupParams {
  final String name;
  final String email;
  final String password;
  final String? phone;
  
  const SignupParams({
    required this.name,
    required this.email,
    required this.password,
    this.phone,
  });
}