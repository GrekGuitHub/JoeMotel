import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/promoter_repository.dart';
import '../../data/repositories/promoter_repository_impl.dart';
import '../../data/datasources/promoter_remote_datasource.dart';
import '../../data/models/promoter_model.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import 'promoters_state.dart';

// Providers
final promotersDataSourceProvider = Provider<PromotersRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return PromotersRemoteDataSource(dioClient);
});

final promotersRepositoryProvider = Provider<PromotersRepository>((ref) {
  final dataSource = ref.watch(promotersDataSourceProvider);
  return PromotersRepositoryImpl(dataSource);
});

// Promoter Profile Notifier
class PromoterProfileNotifier extends StateNotifier<PromoterProfileState> {
  final PromotersRepository _repository;

  PromoterProfileNotifier(this._repository) : super(PromoterProfileInitial());

  Future<void> getPromoterProfile() async {
    try {
      state = PromoterProfileLoading();
      final promoter = await _repository.getPromoterProfile();
      state = PromoterProfileLoaded(promoter);
    } catch (e) {
      state = PromoterProfileError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  Future<void> refresh() async {
    await getPromoterProfile();
  }
}

// Create Promoter Notifier
class CreatePromoterNotifier extends StateNotifier<CreatePromoterState> {
  final PromotersRepository _repository;

  CreatePromoterNotifier(this._repository) : super(CreatePromoterInitial());

  Future<void> createPromoter({
    required String vehicleType,
    String? vehicleNumber,
    String? phoneNumber,
  }) async {
    try {
      state = CreatePromoterLoading();
      
      final request = CreatePromoterRequest(
        vehicleType: vehicleType,
        vehicleNumber: vehicleNumber,
        phoneNumber: phoneNumber,
      );
      
      final promoter = await _repository.createPromoter(request);
      state = CreatePromoterSuccess(promoter);
    } catch (e) {
      state = CreatePromoterError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  void reset() {
    state = CreatePromoterInitial();
  }
}

// Referrals Notifier
class ReferralsNotifier extends StateNotifier<ReferralsState> {
  final PromotersRepository _repository;

  ReferralsNotifier(this._repository) : super(ReferralsInitial());

  Future<void> getPromoterReferrals() async {
    try {
      state = ReferralsLoading();
      final referrals = await _repository.getPromoterReferrals();
      state = ReferralsLoaded(referrals);
    } catch (e) {
      state = ReferralsError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  Future<void> refresh() async {
    await getPromoterReferrals();
  }
}

// Commissions Notifier
class CommissionsNotifier extends StateNotifier<CommissionsState> {
  final PromotersRepository _repository;

  CommissionsNotifier(this._repository) : super(CommissionsInitial());

  Future<void> getPromoterCommissions() async {
    try {
      state = CommissionsLoading();
      final commissions = await _repository.getPromoterCommissions();
      state = CommissionsLoaded(commissions);
    } catch (e) {
      state = CommissionsError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  Future<void> refresh() async {
    await getPromoterCommissions();
  }
}

// State Providers
final promoterProfileProvider =
    StateNotifierProvider<PromoterProfileNotifier, PromoterProfileState>((ref) {
  final repository = ref.watch(promotersRepositoryProvider);
  return PromoterProfileNotifier(repository);
});

final createPromoterProvider =
    StateNotifierProvider<CreatePromoterNotifier, CreatePromoterState>((ref) {
  final repository = ref.watch(promotersRepositoryProvider);
  return CreatePromoterNotifier(repository);
});

final referralsProvider =
    StateNotifierProvider<ReferralsNotifier, ReferralsState>((ref) {
  final repository = ref.watch(promotersRepositoryProvider);
  return ReferralsNotifier(repository);
});

final commissionsProvider =
    StateNotifierProvider<CommissionsNotifier, CommissionsState>((ref) {
  final repository = ref.watch(promotersRepositoryProvider);
  return CommissionsNotifier(repository);
});