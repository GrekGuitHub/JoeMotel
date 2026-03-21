import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/models/login_request.dart';
import '../../data/models/register_request.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/services/secure_storage_service.dart';
import 'auth_state.dart';

// Providers
final dioClientProvider = Provider<DioClient>((ref) => DioClient());

final secureStorageProvider = Provider<SecureStorageService>(
  (ref) => SecureStorageService(),
);

final authDataSourceProvider = Provider<AuthRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return AuthRemoteDataSource(dioClient);
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final dataSource = ref.watch(authDataSourceProvider);
  final secureStorage = ref.watch(secureStorageProvider);
  return AuthRepositoryImpl(dataSource, secureStorage);
});

// Auth State Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;
  
  AuthNotifier(this._repository) : super(AuthInitial());
  
  // Check if user is logged in
  Future<void> checkAuthStatus() async {
    try {
      state = AuthLoading();
      
      final isLoggedIn = await _repository.isLoggedIn();
      
      if (isLoggedIn) {
        final user = await _repository.getProfile();
        state = AuthAuthenticated(user);
      } else {
        state = AuthUnauthenticated();
      }
    } catch (e) {
      state = AuthUnauthenticated();
    }
  }
  
  // Login
  Future<void> login(String login, String password) async {
    try {
      state = AuthLoading();
      
      final request = LoginRequest(login: login, password: password);
      final user = await _repository.login(request);
      
      state = AuthAuthenticated(user);
    } catch (e) {
      state = AuthError(e.toString().replaceAll('Exception: ', ''));
      Future.delayed(const Duration(seconds: 2), () {
        if (state is AuthError) {
          state = AuthUnauthenticated();
        }
      });
    }
  }
  
  // Register - ✅ MODIFIÉ avec support code promo
  Future<void> register({
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
    required String password,
    required String passwordConfirmation,
    String? promoCode,  // ✅ NOUVEAU paramètre optionnel
  }) async {
    try {
      state = AuthLoading();
      
      final request = RegisterRequest(
        firstName: firstName,
        lastName: lastName,
        email: email,
        phone: phone,
        password: password,
        passwordConfirmation: passwordConfirmation,
        promoCode: promoCode,  // ✅ NOUVEAU
      );
      
      final user = await _repository.register(request);
      
      state = AuthAuthenticated(user);
    } catch (e) {
      state = AuthError(e.toString().replaceAll('Exception: ', ''));
      Future.delayed(const Duration(seconds: 2), () {
        if (state is AuthError) {
          state = AuthUnauthenticated();
        }
      });
    }
  }
  
  // Logout
  Future<void> logout() async {
    try {
      await _repository.logout();
      state = AuthUnauthenticated();
    } catch (e) {
      state = AuthUnauthenticated();
    }
  }
  
  // Get current user
  User? get currentUser {
    final currentState = state;
    if (currentState is AuthAuthenticated) {
      return currentState.user;
    }
    return null;
  }
  
  // Refresh profile
  Future<void> refreshProfile() async {
    try {
      final user = await _repository.getProfile();
      state = AuthAuthenticated(user);
    } catch (e) {
      // Keep current state if refresh fails
    }
  }
}

// Auth Provider
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repository = ref.watch(authRepositoryProvider);
  return AuthNotifier(repository);
});

// Helper provider to get current user
final currentUserProvider = Provider<User?>((ref) {
  final authState = ref.watch(authProvider);
  if (authState is AuthAuthenticated) {
    return authState.user;
  }
  return null;
});

// Helper provider to check if authenticated
final isAuthenticatedProvider = Provider<bool>((ref) {
  final authState = ref.watch(authProvider);
  return authState is AuthAuthenticated;
});