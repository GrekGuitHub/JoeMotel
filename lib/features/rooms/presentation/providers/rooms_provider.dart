import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/rooms_repository.dart';
import '../../domain/entities/room_entity.dart';
import '../../data/repositories/rooms_repository_impl.dart';
import '../../data/datasources/rooms_remote_datasource.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import 'rooms_state.dart';

// Providers
final roomsDataSourceProvider = Provider<RoomsRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return RoomsRemoteDataSource(dioClient);
});

final roomsRepositoryProvider = Provider<RoomsRepository>((ref) {
  final dataSource = ref.watch(roomsDataSourceProvider);
  return RoomsRepositoryImpl(dataSource);
});

// Rooms State Notifier
class RoomsNotifier extends StateNotifier<RoomsState> {
  final RoomsRepository _repository;

  RoomsNotifier(this._repository) : super(RoomsInitial());

  // Get all rooms
  Future<void> getAllRooms({int? perPage}) async {
    try {
      state = RoomsLoading();
      final rooms = await _repository.getAllRooms(perPage: perPage);
      state = RoomsLoaded(rooms);
    } catch (e) {
      state = RoomsError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  // Get available rooms
  Future<void> getAvailableRooms() async {
    try {
      state = RoomsLoading();
      final rooms = await _repository.getAvailableRooms();
      state = RoomsLoaded(rooms);
    } catch (e) {
      state = RoomsError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  // Check availability
  Future<void> checkAvailability({
    required String checkIn,
    required String checkOut,
    int? roomTypeId,
  }) async {
    try {
      state = RoomsLoading();
      final rooms = await _repository.checkAvailability(
        checkIn: checkIn,
        checkOut: checkOut,
        roomTypeId: roomTypeId,
      );
      state = RoomsLoaded(rooms);
    } catch (e) {
      state = RoomsError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  // Get rooms by type
  Future<void> getRoomsByType(int typeId) async {
    try {
      state = RoomsLoading();
      final rooms = await _repository.getRoomsByType(typeId);
      state = RoomsLoaded(rooms);
    } catch (e) {
      state = RoomsError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  // Refresh
  Future<void> refresh() async {
    await getAllRooms();
  }
}

// Room Detail Notifier
class RoomDetailNotifier extends StateNotifier<RoomDetailState> {
  final RoomsRepository _repository;

  RoomDetailNotifier(this._repository) : super(RoomDetailInitial());

  // Get room details
  Future<void> getRoomDetails(int id) async {
    try {
      state = RoomDetailLoading();
      final room = await _repository.getRoomDetails(id);
      state = RoomDetailLoaded(room);
    } catch (e) {
      state = RoomDetailError(e.toString().replaceAll('Exception: ', ''));
    }
  }
}

// Providers
final roomsProvider = StateNotifierProvider<RoomsNotifier, RoomsState>((ref) {
  final repository = ref.watch(roomsRepositoryProvider);
  return RoomsNotifier(repository);
});

final roomDetailProvider =
    StateNotifierProvider<RoomDetailNotifier, RoomDetailState>((ref) {
  final repository = ref.watch(roomsRepositoryProvider);
  return RoomDetailNotifier(repository);
});