import '../../domain/repositories/rooms_repository.dart';
import '../../domain/entities/room_entity.dart';
import '../../data/datasources/rooms_remote_datasource.dart';

class RoomsRepositoryImpl implements RoomsRepository {
  final RoomsRemoteDataSource _remoteDataSource;

  RoomsRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<Room>> getAllRooms({int? perPage}) async {
    final roomModels = await _remoteDataSource.getAllRooms(perPage: perPage);
    return roomModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Room>> getAvailableRooms() async {
    final roomModels = await _remoteDataSource.getAvailableRooms();
    return roomModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Room> getRoomDetails(int id) async {
    final roomModel = await _remoteDataSource.getRoomDetails(id);
    return roomModel.toEntity();
  }

  @override
  Future<List<Room>> checkAvailability({
    required String checkIn,
    required String checkOut,
    int? roomTypeId,
  }) async {
    final roomModels = await _remoteDataSource.checkAvailability(
      checkIn: checkIn,
      checkOut: checkOut,
      roomTypeId: roomTypeId,
    );
    return roomModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<List<Room>> getRoomsByType(int typeId) async {
    final roomModels = await _remoteDataSource.getRoomsByType(typeId);
    return roomModels.map((model) => model.toEntity()).toList();
  }
}