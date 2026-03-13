import '../../domain/repositories/booking_repository.dart';
import '../../domain/entities/booking_entity.dart';
import '../datasources/booking_remote_datasource.dart';
import '../models/create_booking_request.dart';

class BookingsRepositoryImpl implements BookingsRepository {
  final BookingsRemoteDataSource _remoteDataSource;

  BookingsRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<Booking>> getUserBookings() async {
    final bookingModels = await _remoteDataSource.getUserBookings();
    return bookingModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<Booking> getBookingDetails(int id) async {
    final bookingModel = await _remoteDataSource.getBookingDetails(id);
    return bookingModel.toEntity();
  }

  @override
  Future<Booking> getBookingByCode(String code) async {
    final bookingModel = await _remoteDataSource.getBookingByCode(code);
    return bookingModel.toEntity();
  }

  @override
  Future<Booking> createBooking(CreateBookingRequest request) async {
    final bookingModel = await _remoteDataSource.createBooking(request);
    return bookingModel.toEntity();
  }

  @override
  Future<void> cancelBooking(int id) async {
    await _remoteDataSource.cancelBooking(id);
  }
}