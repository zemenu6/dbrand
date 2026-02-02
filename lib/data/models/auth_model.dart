import 'package:json_annotation/json_annotation.dart';

part 'auth_model.g.dart';

@JsonSerializable()
class LoginRequest {
  @JsonKey(name: 'email')
  final String email;
  
  @JsonKey(name: 'password')
  final String password;

  const LoginRequest({
    required this.email,
    required this.password,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) => _$LoginRequestFromJson(json);
  Map<String, dynamic> toJson() => _$LoginRequestToJson(this);
}

@JsonSerializable()
class SignupRequest {
  @JsonKey(name: 'name')
  final String name;
  
  @JsonKey(name: 'email')
  final String email;
  
  @JsonKey(name: 'phone')
  final String? phone;
  
  @JsonKey(name: 'password')
  final String password;

  const SignupRequest({
    required this.name,
    required this.email,
    this.phone,
    required this.password,
  });

  factory SignupRequest.fromJson(Map<String, dynamic> json) => _$SignupRequestFromJson(json);
  Map<String, dynamic> toJson() => _$SignupRequestToJson(this);
}

@JsonSerializable()
class AuthResponse {
  @JsonKey(name: 'token')
  final String token;
  
  @JsonKey(name: 'type')
  final String type;
  
  @JsonKey(name: 'role')
  final String role;
  
  @JsonKey(name: 'name')
  final String name;
  
  @JsonKey(name: 'email')
  final String email;

  const AuthResponse({
    required this.token,
    required this.type,
    required this.role,
    required this.name,
    required this.email,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) => _$AuthResponseFromJson(json);
  Map<String, dynamic> toJson() => _$AuthResponseToJson(this);
}
