import '../../domain/entities/room_entity.dart';

// Rooms State
sealed class RoomsState {}

class RoomsInitial extends RoomsState {}

class RoomsLoading extends RoomsState {}

class RoomsLoaded extends RoomsState {
  final List<Room> rooms;
  
  RoomsLoaded(this.rooms);
}

class RoomsError extends RoomsState {
  final String message;
  
  RoomsError(this.message);
}

// Room Detail State
sealed class RoomDetailState {}

class RoomDetailInitial extends RoomDetailState {}

class RoomDetailLoading extends RoomDetailState {}

class RoomDetailLoaded extends RoomDetailState {
  final Room room;
  
  RoomDetailLoaded(this.room);
}

class RoomDetailError extends RoomDetailState {
  final String message;
  
  RoomDetailError(this.message);
}