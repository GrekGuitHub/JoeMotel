import '../entities/room_entity.dart';

abstract class RoomsRepository {
  Future<List<Room>> getAllRooms({int? perPage});
  Future<List<Room>> getAvailableRooms();
  Future<Room> getRoomDetails(int id);
  Future<List<Room>> checkAvailability({
    required String checkIn,
    required String checkOut,
    int? roomTypeId,
  });
  Future<List<Room>> getRoomsByType(int typeId);
}