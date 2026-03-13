import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/user.dart';
import '../../data/models/login_request.dart';
import '../../data/models/register_request.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../../../core/services/secure_storage_service.dart';
import '../../../../core/constants/storage_keys.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final SecureStorageService _secureStorage;
  
  AuthRepositoryImpl(this._remoteDataSource, this._secureStorage);
  
  @override
  Future<User> login(LoginRequest request) async {
    final authResponse = await _remoteDataSource.login(request);
    
    // Save token
    await _secureStorage.write(StorageKeys.accessToken, authResponse.token);
    await _secureStorage.write(StorageKeys.userId, authResponse.user.id.toString());
    await _secureStorage.write(StorageKeys.userRole, authResponse.user.role);
    
    return authResponse.user.toEntity();
  }
  
  @override
  Future<User> register(RegisterRequest request) async {
    final authResponse = await _remoteDataSource.register(request);
    
    // Save token
    await _secureStorage.write(StorageKeys.accessToken, authResponse.token);
    await _secureStorage.write(StorageKeys.userId, authResponse.user.id.toString());
    await _secureStorage.write(StorageKeys.userRole, authResponse.user.role);
    
    return authResponse.user.toEntity();
  }
  
  @override
  Future<User> getProfile() async {
    final userModel = await _remoteDataSource.getProfile();
    return userModel.toEntity();
  }
  
  @override
  Future<void> logout() async {
    await _remoteDataSource.logout();
    await clearToken();
  }
  
  @override
  Future<User> updateProfile(Map<String, dynamic> data) async {
    final userModel = await _remoteDataSource.updateProfile(data);
    return userModel.toEntity();
  }
  
  @override
  Future<bool> isLoggedIn() async {
    final token = await _secureStorage.read(StorageKeys.accessToken);
    return token != null && token.isNotEmpty;
  }
  
  @override
  Future<String?> getToken() async {
    return await _secureStorage.read(StorageKeys.accessToken);
  }
  
  @override
  Future<void> saveToken(String token) async {
    await _secureStorage.write(StorageKeys.accessToken, token);
  }
  
  @override
  Future<void> clearToken() async {
    await _secureStorage.delete(StorageKeys.accessToken);
    await _secureStorage.delete(StorageKeys.userId);
    await _secureStorage.delete(StorageKeys.userRole);
  }
}