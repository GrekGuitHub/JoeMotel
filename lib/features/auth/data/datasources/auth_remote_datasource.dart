import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_response.dart';
import '../../../../core/network/auth_response.dart';
import '../models/login_request.dart';
import '../models/register_request.dart';
import '../models/user_model.dart';

class AuthRemoteDataSource {
  final DioClient _dioClient;
  
  AuthRemoteDataSource(this._dioClient);
  
  /// Login
  Future<AuthResponse> login(LoginRequest request) async {
    try {
      final response = await _dioClient.post(
        ApiConstants.login,
        data: request.toJson(),
      );
      
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => AuthResponse.fromJson(data as Map<String, dynamic>),
      );
      
      if (apiResponse.isSuccess && apiResponse.data != null) {
        return apiResponse.data!;
      } else {
        throw Exception(apiResponse.message ?? 'Erreur de connexion');
      }
    } on DioException catch (e) {
      if (e.response?.data != null) {
        final apiResponse = ApiResponse.fromJson(e.response!.data, null);
        throw Exception(apiResponse.message ?? 'Erreur de connexion');
      }
      throw Exception('Erreur réseau. Vérifiez votre connexion.');
    }
  }
  
  /// Register
  Future<AuthResponse> register(RegisterRequest request) async {
    try {
      final response = await _dioClient.post(
        ApiConstants.register,
        data: request.toJson(),
      );
      
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => AuthResponse.fromJson(data as Map<String, dynamic>),
      );
      
      if (apiResponse.isSuccess && apiResponse.data != null) {
        return apiResponse.data!;
      } else {
        throw Exception(apiResponse.message ?? 'Erreur lors de l\'inscription');
      }
    } on DioException catch (e) {
      if (e.response?.data != null) {
        final apiResponse = ApiResponse.fromJson(e.response!.data, null);
        throw Exception(apiResponse.message ?? 'Erreur lors de l\'inscription');
      }
      throw Exception('Erreur réseau. Vérifiez votre connexion.');
    }
  }
  
  /// Get Profile
  Future<UserModel> getProfile() async {
    try {
      final response = await _dioClient.get(ApiConstants.profile);
      
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => UserModel.fromJson(data as Map<String, dynamic>),
      );
      
      if (apiResponse.isSuccess && apiResponse.data != null) {
        return apiResponse.data!;
      } else {
        throw Exception(apiResponse.message ?? 'Erreur lors de la récupération du profil');
      }
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        throw Exception('Session expirée. Veuillez vous reconnecter.');
      }
      throw Exception('Erreur réseau. Vérifiez votre connexion.');
    }
  }
  
  /// Logout
  Future<void> logout() async {
    try {
      await _dioClient.post(ApiConstants.logout);
    } on DioException catch (e) {
      // Ignore errors on logout
      print('Logout error: ${e.message}');
    }
  }
  
  /// Update Profile
  Future<UserModel> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await _dioClient.put(
        ApiConstants.updateProfile,
        data: data,
      );
      
      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => UserModel.fromJson(data as Map<String, dynamic>),
      );
      
      if (apiResponse.isSuccess && apiResponse.data != null) {
        return apiResponse.data!;
      } else {
        throw Exception(apiResponse.message ?? 'Erreur lors de la mise à jour');
      }
    } on DioException catch (e) {
      if (e.response?.data != null) {
        final apiResponse = ApiResponse.fromJson(e.response!.data, null);
        throw Exception(apiResponse.message ?? 'Erreur lors de la mise à jour');
      }
      throw Exception('Erreur réseau. Vérifiez votre connexion.');
    }
  }
}