import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_response.dart';
import '../models/promoter_model.dart';

class PromotersRemoteDataSource {
  final DioClient _dioClient;

  PromotersRemoteDataSource(this._dioClient);

  /// Get current user's promoter profile
  Future<PromoterModel> getPromoterProfile() async {
    try {
      final response = await _dioClient.get(ApiConstants.promoterProfile);

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => PromoterModel.fromJson(data as Map<String, dynamic>),
      );

      if (apiResponse.isSuccess && apiResponse.data != null) {
        return apiResponse.data!;
      } else {
        throw Exception(apiResponse.message ?? 'Erreur lors du chargement');
      }
    } on DioException catch (e) {
      throw Exception('Erreur réseau: ${e.message}');
    }
  }

  /// Create promoter account
  Future<PromoterModel> createPromoter(CreatePromoterRequest request) async {
    try {
      final response = await _dioClient.post(
        ApiConstants.promoterRegister,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => PromoterModel.fromJson(data as Map<String, dynamic>),
      );

      if (apiResponse.isSuccess && apiResponse.data != null) {
        return apiResponse.data!;
      } else {
        throw Exception(apiResponse.message ?? 'Erreur lors de la création');
      }
    } on DioException catch (e) {
      if (e.response?.data != null) {
        final apiResponse = ApiResponse.fromJson(e.response!.data, null);
        throw Exception(apiResponse.message ?? 'Erreur lors de la création');
      }
      throw Exception('Erreur réseau: ${e.message}');
    }
  }

  /// Get promoter's referrals
  Future<List<ReferralModel>> getPromoterReferrals() async {
    try {
      final response = await _dioClient.get(ApiConstants.promoterReferrals);

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => (data as List)
            .map((json) => ReferralModel.fromJson(json as Map<String, dynamic>))
            .toList(),
      );

      if (apiResponse.isSuccess && apiResponse.data != null) {
        return apiResponse.data!;
      } else {
        throw Exception(apiResponse.message ?? 'Erreur lors du chargement');
      }
    } on DioException catch (e) {
      throw Exception('Erreur réseau: ${e.message}');
    }
  }

  /// Get promoter's commissions
  Future<List<ReferralModel>> getPromoterCommissions() async {
    try {
      final response = await _dioClient.get(ApiConstants.promoterCommissions);

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => (data as List)
            .map((json) => ReferralModel.fromJson(json as Map<String, dynamic>))
            .toList(),
      );

      if (apiResponse.isSuccess && apiResponse.data != null) {
        return apiResponse.data!;
      } else {
        throw Exception(apiResponse.message ?? 'Erreur lors du chargement');
      }
    } on DioException catch (e) {
      throw Exception('Erreur réseau: ${e.message}');
    }
  }

  /// Get promoter statistics
  Future<Map<String, dynamic>> getPromoterStats() async {
    try {
      final response = await _dioClient.get(ApiConstants.promoterStats);

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => data as Map<String, dynamic>,
      );

      if (apiResponse.isSuccess && apiResponse.data != null) {
        return apiResponse.data!;
      } else {
        throw Exception(apiResponse.message ?? 'Erreur lors du chargement');
      }
    } on DioException catch (e) {
      throw Exception('Erreur réseau: ${e.message}');
    }
  }
}