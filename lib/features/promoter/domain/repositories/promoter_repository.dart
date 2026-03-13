import '../entities/promoter_entity.dart';
import '../../data/models/promoter_model.dart';

abstract class PromotersRepository {
  Future<Promoter> getPromoterProfile();
  Future<Promoter> createPromoter(CreatePromoterRequest request);
  Future<List<Referral>> getPromoterReferrals();
  Future<List<Referral>> getPromoterCommissions();
  Future<Map<String, dynamic>> getPromoterStats();
}