import '../../domain/entities/user.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';

abstract class AuthRepository {
  Future<User> login(LoginRequest request);
  Future<User> register(RegisterRequest request);
  Future<User> getProfile();
  Future<void> logout();
  Future<User> updateProfile(Map<String, dynamic> data);
  Future<bool> isLoggedIn();
  Future<String?> getToken();
  Future<void> saveToken(String token);
  Future<void> clearToken();
}