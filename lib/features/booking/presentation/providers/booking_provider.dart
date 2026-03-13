import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/repositories/booking_repository.dart';
import '../../domain/entities/booking_entity.dart';
import '../../data/repositories/booking_repository_impl.dart';
import '../../data/datasources/booking_remote_datasource.dart';
import '../../data/models/create_booking_request.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import 'bookings_state.dart';

// Providers
final bookingsDataSourceProvider = Provider<BookingsRemoteDataSource>((ref) {
  final dioClient = ref.watch(dioClientProvider);
  return BookingsRemoteDataSource(dioClient);
});

final bookingsRepositoryProvider = Provider<BookingsRepository>((ref) {
  final dataSource = ref.watch(bookingsDataSourceProvider);
  return BookingsRepositoryImpl(dataSource);
});

// Bookings List Notifier
class BookingsNotifier extends StateNotifier<BookingsState> {
  final BookingsRepository _repository;

  BookingsNotifier(this._repository) : super(BookingsInitial());

  // Get user bookings
  Future<void> getUserBookings() async {
    try {
      state = BookingsLoading();
      final bookings = await _repository.getUserBookings();
      state = BookingsLoaded(bookings);
    } catch (e) {
      state = BookingsError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  // Refresh
  Future<void> refresh() async {
    await getUserBookings();
  }
}

// Booking Detail Notifier
class BookingDetailNotifier extends StateNotifier<BookingDetailState> {
  final BookingsRepository _repository;

  BookingDetailNotifier(this._repository) : super(BookingDetailInitial());

  // Get booking details
  Future<void> getBookingDetails(int id) async {
    try {
      state = BookingDetailLoading();
      final booking = await _repository.getBookingDetails(id);
      state = BookingDetailLoaded(booking);
    } catch (e) {
      state = BookingDetailError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  // Get booking by code
  Future<void> getBookingByCode(String code) async {
    try {
      state = BookingDetailLoading();
      final booking = await _repository.getBookingByCode(code);
      state = BookingDetailLoaded(booking);
    } catch (e) {
      state = BookingDetailError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  // Cancel booking
  Future<void> cancelBooking(int id) async {
    try {
      await _repository.cancelBooking(id);
      // Reload booking details
      await getBookingDetails(id);
    } catch (e) {
      state = BookingDetailError(e.toString().replaceAll('Exception: ', ''));
    }
  }
}

// Create Booking Notifier
class CreateBookingNotifier extends StateNotifier<CreateBookingState> {
  final BookingsRepository _repository;

  CreateBookingNotifier(this._repository) : super(CreateBookingInitial());

  // Create booking
  Future<void> createBooking({
    required int roomId,
    required String checkIn,
    required String checkOut,
    String? notes,
  }) async {
    try {
      state = CreateBookingLoading();
      
      final request = CreateBookingRequest(
        roomId: roomId,
        checkIn: checkIn,
        checkOut: checkOut,
        notes: notes,
      );
      
      final booking = await _repository.createBooking(request);
      state = CreateBookingSuccess(booking);
    } catch (e) {
      state = CreateBookingError(e.toString().replaceAll('Exception: ', ''));
    }
  }

  // Reset state
  void reset() {
    state = CreateBookingInitial();
  }
}

// State Providers
final bookingsProvider = StateNotifierProvider<BookingsNotifier, BookingsState>((ref) {
  final repository = ref.watch(bookingsRepositoryProvider);
  return BookingsNotifier(repository);
});

final bookingDetailProvider =
    StateNotifierProvider<BookingDetailNotifier, BookingDetailState>((ref) {
  final repository = ref.watch(bookingsRepositoryProvider);
  return BookingDetailNotifier(repository);
});

final createBookingProvider =
    StateNotifierProvider<CreateBookingNotifier, CreateBookingState>((ref) {
  final repository = ref.watch(bookingsRepositoryProvider);
  return CreateBookingNotifier(repository);
});