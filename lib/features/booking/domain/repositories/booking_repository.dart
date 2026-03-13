import '../entities/booking_entity.dart';
import '../../data/models/create_booking_request.dart';

abstract class BookingsRepository {
  Future<List<Booking>> getUserBookings();
  Future<Booking> getBookingDetails(int id);
  Future<Booking> getBookingByCode(String code);
  Future<Booking> createBooking(CreateBookingRequest request);
  Future<void> cancelBooking(int id);
}