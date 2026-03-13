import '../../domain/repositories/promoter_repository.dart';
import '../../domain/entities/promoter_entity.dart';
import '../datasources/promoter_remote_datasource.dart';
import '../models/promoter_model.dart';

class PromotersRepositoryImpl implements PromotersRepository {
  final PromotersRemoteDataSource _remoteDataSource;

  PromotersRepositoryImpl(this._remoteDataSource);

  @override
  Future<Promoter> getPromoterProfile() async {
    final promoterModel = await _remoteDataSource.getPromoterProfile();
    return promoterModel.toEntity();
  }

  @override
  Future<Promoter> createPromoter(CreatePromoterRequest request) async {
    final promoterModel = await _remoteDataSource.createPromoter(request);
    return promoterModel.toEntity();
  }

  @override
  Future<List<Referral>> getPromoterReferrals() async {
    final referralModels = await _remoteDataSource.getPromoterReferrals();
    return referralModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Referral>> getPromoterCommissions() async {
    final referralModels = await _remoteDataSource.getPromoterCommissions();
    return referralModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Map<String, dynamic>> getPromoterStats() async {
    return await _remoteDataSource.getPromoterStats();
  }
}