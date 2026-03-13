import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_response.dart';
import '../models/booking_model.dart';
import '../models/create_booking_request.dart';

class BookingsRemoteDataSource {
  final DioClient _dioClient;

  BookingsRemoteDataSource(this._dioClient);

  /// Get all user bookings
  Future<List<BookingModel>> getUserBookings() async {
    try {
      final response = await _dioClient.get(ApiConstants.bookings);

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => (data as List)
            .map((json) => BookingModel.fromJson(json as Map<String, dynamic>))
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

  /// Get booking details
  Future<BookingModel> getBookingDetails(int id) async {
    try {
      final response = await _dioClient.get('${ApiConstants.bookingDetail}/$id');

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => BookingModel.fromJson(data as Map<String, dynamic>),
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

  /// Get booking by code
  Future<BookingModel> getBookingByCode(String code) async {
    try {
      final response = await _dioClient.get('${ApiConstants.bookingByCode}/$code');

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => BookingModel.fromJson(data as Map<String, dynamic>),
      );

      if (apiResponse.isSuccess && apiResponse.data != null) {
        return apiResponse.data!;
      } else {
        throw Exception(apiResponse.message ?? 'Réservation introuvable');
      }
    } on DioException catch (e) {
      throw Exception('Erreur réseau: ${e.message}');
    }
  }

  /// Create booking
  Future<BookingModel> createBooking(CreateBookingRequest request) async {
    try {
      final response = await _dioClient.post(
        ApiConstants.createBooking,
        data: request.toJson(),
      );

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => BookingModel.fromJson(data as Map<String, dynamic>),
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

  /// Cancel booking
  Future<void> cancelBooking(int id) async {
    try {
      final response = await _dioClient.post('${ApiConstants.cancelBooking}/$id');

      final apiResponse = ApiResponse.fromJson(response.data, null);

      if (!apiResponse.isSuccess) {
        throw Exception(apiResponse.message ?? 'Erreur lors de l\'annulation');
      }
    } on DioException catch (e) {
      if (e.response?.data != null) {
        final apiResponse = ApiResponse.fromJson(e.response!.data, null);
        throw Exception(apiResponse.message ?? 'Erreur lors de l\'annulation');
      }
      throw Exception('Erreur réseau: ${e.message}');
    }
  }
}