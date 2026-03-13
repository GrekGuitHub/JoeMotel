import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_response.dart';
import '../models/room_model.dart';

class RoomsRemoteDataSource {
  final DioClient _dioClient;

  RoomsRemoteDataSource(this._dioClient);

  /// Get all rooms
  Future<List<RoomModel>> getAllRooms({int? perPage}) async {
    try {
      final queryParams = perPage != null ? {'per_page': perPage} : null;
      
      final response = await _dioClient.get(
        ApiConstants.rooms,
        queryParameters: queryParams,
      );

      final data = response.data['data'];
      
      if (data is List) {
        return data
            .map((json) => RoomModel.fromJson(json as Map<String, dynamic>))
            .toList();
      } else if (data is Map && data.containsKey('data')) {
        // Paginated response
        return (data['data'] as List)
            .map((json) => RoomModel.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      
      return [];
    } on DioException catch (e) {
      throw Exception('Erreur lors du chargement des chambres: ${e.message}');
    }
  }

  /// Get available rooms only
  Future<List<RoomModel>> getAvailableRooms() async {
    try {
      final response = await _dioClient.get(ApiConstants.roomsAvailable);

      final data = response.data['data'] as List;
      return data
          .map((json) => RoomModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw Exception('Erreur lors du chargement des chambres: ${e.message}');
    }
  }

  /// Get room details
  Future<RoomModel> getRoomDetails(int id) async {
    try {
      final response = await _dioClient.get('${ApiConstants.roomDetail}/$id');

      final apiResponse = ApiResponse.fromJson(
        response.data,
        (data) => RoomModel.fromJson(data as Map<String, dynamic>),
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

  /// Check availability
  Future<List<RoomModel>> checkAvailability({
    required String checkIn,
    required String checkOut,
    int? roomTypeId,
  }) async {
    try {
      final response = await _dioClient.post(
        ApiConstants.checkAvailability,
        data: {
          'check_in': checkIn,
          'check_out': checkOut,
          if (roomTypeId != null) 'room_type_id': roomTypeId,
        },
      );

      final data = response.data['data'] as List;
      return data
          .map((json) => RoomModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw Exception('Erreur lors de la vérification: ${e.message}');
    }
  }

  /// Get rooms by type
  Future<List<RoomModel>> getRoomsByType(int typeId) async {
    try {
      final response = await _dioClient.get('${ApiConstants.roomsByType}/$typeId');

      final data = response.data['data'] as List;
      return data
          .map((json) => RoomModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw Exception('Erreur lors du chargement: ${e.message}');
    }
  }
}