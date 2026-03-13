import '../../domain/entities/booking_entity.dart';

// Bookings List State
sealed class BookingsState {}

class BookingsInitial extends BookingsState {}

class BookingsLoading extends BookingsState {}

class BookingsLoaded extends BookingsState {
  final List<Booking> bookings;
  
  BookingsLoaded(this.bookings);
}

class BookingsError extends BookingsState {
  final String message;
  
  BookingsError(this.message);
}

// Booking Detail State
sealed class BookingDetailState {}

class BookingDetailInitial extends BookingDetailState {}

class BookingDetailLoading extends BookingDetailState {}

class BookingDetailLoaded extends BookingDetailState {
  final Booking booking;
  
  BookingDetailLoaded(this.booking);
}

class BookingDetailError extends BookingDetailState {
  final String message;
  
  BookingDetailError(this.message);
}

// Create Booking State
sealed class CreateBookingState {}

class CreateBookingInitial extends CreateBookingState {}

class CreateBookingLoading extends CreateBookingState {}

class CreateBookingSuccess extends CreateBookingState {
  final Booking booking;
  
  CreateBookingSuccess(this.booking);
}

class CreateBookingError extends CreateBookingState {
  final String message;
  
  CreateBookingError(this.message);
}