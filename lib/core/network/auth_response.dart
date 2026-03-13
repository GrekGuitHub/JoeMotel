import '../../features/auth/data/models/user_model.dart';

class AuthResponse {
  final UserModel user;
  final String token;
  final String tokenType;
  
  AuthResponse({
    required this.user,
    required this.token,
    required this.tokenType,
  });
  
  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
      token: json['token'] as String,
      tokenType: json['token_type'] as String? ?? 'Bearer',
    );
  }
}