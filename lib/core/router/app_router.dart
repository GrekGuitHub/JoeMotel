import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/presentation/screens/splash_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/rooms/presentation/screens/rooms_list_screen.dart';
import '../../features/rooms/presentation/screens/room_detail_screen.dart';
import '../../features/auth/presentation/providers/auth_provider.dart';
import '../constants/app_colors.dart';
import '../../features/booking/presentation/screens/booking_create_screen.dart';
import '../../features/booking/presentation/screens/bookings_list_screen.dart';
import '../../features/booking/presentation/screens/booking_confirmation_screen.dart';
import '../../features/booking/presentation/screens/booking_detail_screen.dart';
import '../../features/home/home_sreen.dart';
import '../../features/profile/presentation/screens/settings_screen.dart';
import '../../features/profile/presentation/screens/change_password_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/promoter/presentation/screens/promoter_registration_screen.dart';
import '../../features/promoter/presentation/screens/promoter_Commissions_screen.dart';
import '../../features/promoter/presentation/screens/promoter_referalls_screen.dart';
import '../../features/promoter/presentation/screens/promoter_dashboard_screen.dart';



class AppRouter {
  // Route names
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String home = '/home';
  static const String rooms = '/rooms';
  static const String roomDetail = '/room-detail';
  static const String bookingConfirmation = '/booking-confirmation';
  static const String bookingsList = '/booking-list';
  static const String bookingDetail = '/booking-detail';
  static const String bookingCreate = '/booking-create';
  static const String profile = '/profile';
  static const String setting = '/settings';
  static const String changePassword = '/changePassword';
  static const String editProfile = '/editprofile';
  static const String promoterDashboard = '/promoter-dashboard';
 static const String promoterRegister = '/promoter-register';
  static const String promoterCommissions = '/promoter-commition';
  static const String promoterReferrals = '/promoter-referrals';

  // Generate routes
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());

      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case rooms:
        return MaterialPageRoute(builder: (_) => const RoomsListScreen());

      case bookingsList:
        return MaterialPageRoute(builder: (_) => const BookingsListScreen());

      case bookingConfirmation:
        final bookingId = settings.arguments as int; 
        return MaterialPageRoute(
          builder: (_) => BookingConfirmationScreen(bookingId: bookingId),
        );

      case bookingCreate:
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (_) => BookingCreateScreen(
            roomId: args['roomId'] as int,
            roomName: args['roomName'] as String,
            pricePerNight: args['pricePerNight'] as double,
          ),
        );

      case bookingDetail:
        final bookingId = settings.arguments as int;
        return MaterialPageRoute(builder: (_) =>  BookingDetailScreen(bookingId: bookingId)
        );

      case roomDetail:
        final roomId = settings.arguments as int;
        return MaterialPageRoute(
          builder: (_) => RoomDetailScreen(roomId: roomId),
        );

      case setting:
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

      case changePassword:
        return MaterialPageRoute(builder: (_) => const ChangePasswordScreen());
      
      case editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case promoterDashboard:
        return MaterialPageRoute(builder: (_) => const PromoterDashboardScreen());

      case promoterRegister:
        return MaterialPageRoute(builder: (_) => const PromoterRegistrationScreen());

      case promoterCommissions:
        return MaterialPageRoute(builder: (_) => const PromoterCommissionsScreen());

      case promoterReferrals:
        return MaterialPageRoute(builder: (_) => const PromoterReferralsScreen());



      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('Route ${settings.name} non trouvée')),
          ),
        );
    }
  }
}


