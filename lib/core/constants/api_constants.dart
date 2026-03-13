class ApiConstants {
  // Base URL
  static const String baseUrl = 'http://192.168.1.252:8000/api';

  // Auth Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String logout = '/auth/logout';
  static const String logoutAll = '/auth/logout-all';
  static const String profile = '/profile';
  static const String updateProfile = '/profile';
  static const String changePassword = '/profile/change-password';

  // Rooms Endpoints
  static const String rooms = '/rooms';
  static const String roomsAvailable = '/rooms/available';
  static const String roomDetail = '/rooms'; // + /{id}
  static const String checkAvailability = '/rooms/check-availability';
  static const String roomsByType = '/rooms/type'; // + /{typeId}

  // Amenities
  static const String amenities = '/amenities';

  // Bookings Endpoints
  static const String createBooking = '/bookings';
  static const String bookings = '/bookings';
  static const String bookingDetail = '/bookings'; // + /{id}
  static const String bookingByCode = '/bookings/code'; // + /{code}
  static const String cancelBooking = '/bookings'; // + /{id}/cancel

  // Admin Bookings
  static const String adminBookings = '/admin/bookings';
  static const String adminBookingCheckIn =
      '/admin/bookings'; // + /{id}/check-in
  static const String adminBookingCheckOut =
      '/admin/bookings'; // + /{id}/check-out

  // Payments Endpoints
  static const String payments = '/payments';
  static const String processPayment = '/payments/process';

  // Admin Rooms
  static const String adminRooms = '/admin/rooms';
  static const String adminRoomToggle =
      '/admin/rooms'; // + /{id}/toggle-availability
  static const String adminRoomStats = '/admin/rooms'; // + /{id}/statistics

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Headers
  static const String contentType = 'application/json';
  static const String accept = 'application/json';

  //Promoters
  static const String promoterProfile = '/promoter/profile';
  static const String promoterRegister = '/promoter/register';
  static const String promoterReferrals = '/promoter/referrals';
  static const String promoterCommissions = '/promoter/commissions';
  static const String promoterStats = '/promoter/stats';
}
