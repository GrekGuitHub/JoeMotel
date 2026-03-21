import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/router/app_router.dart';
import '../auth/presentation/providers/auth_provider.dart';
import '../booking/presentation/providers/booking_provider.dart';
import 'widgets/home_header.dart';
import 'widgets/home_stats.dart';
import 'widgets/quick_actions.dart';
import 'widgets/promotions_carousel.dart';
import 'widgets/recommended_rooms.dart';
import 'widgets/motel_info_card.dart';
import'../../core/router/app_router.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    // Charger les réservations de l'utilisateur
    Future.microtask(() {
      ref.read(bookingsProvider.notifier).getUserBookings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _currentIndex == 0
            ? _buildHomeContent(user)
            : _buildOtherPages(),
      ),
      bottomNavigationBar: _buildBottomNavBar(),
    );
  }

  Widget _buildHomeContent(user) {
    return RefreshIndicator(
      onRefresh: () async {
        await ref.read(bookingsProvider.notifier).refresh();
      },
      color: AppColors.primary,
      backgroundColor: AppColors.surface,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header avec profil
            HomeHeader(user: user),

            const SizedBox(height: 24),

            // Statistiques rapides
            const HomeStats(),

            const SizedBox(height: 24),

            // Actions rapides
            const QuickActions(),

            const SizedBox(height: 24),
            const SizedBox(height: 24),

            // Bouton Devenir Promoteur
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, AppRouter.promoterRegister);
                },
                icon: const Icon(Icons.local_taxi, color: Colors.black),
                label: const Text(
                  'Devenir Promoteur',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            // Promotions carousel
            const PromotionsCarousel(),

            const SizedBox(height: 24),

            // Chambres recommandées
            const RecommendedRooms(),

            const SizedBox(height: 24),

            // Informations du motel
            const MotelInfoCard(),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildOtherPages() {
    switch (_currentIndex) {
      case 1:
        // Rediriger vers RoomsListScreen
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.pushNamed(context, AppRouter.rooms);
          setState(() => _currentIndex = 0);
        });
        return const SizedBox.shrink();
      case 2:
        // Rediriger vers BookingsListScreen
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.pushNamed(context, AppRouter.bookingsList);
          setState(() => _currentIndex = 0);
        });
        return const SizedBox.shrink();
      case 3:
        // Rediriger vers ProfileScreen
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.pushNamed(context, AppRouter.profile);
          setState(() => _currentIndex = 0);
        });
        return const SizedBox.shrink();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildBottomNavBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        backgroundColor: AppColors.surface,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textTertiary,
        type: BottomNavigationBarType.fixed,
        elevation: 0,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.hotel_outlined),
            activeIcon: Icon(Icons.hotel),
            label: 'Chambres',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_online_outlined),
            activeIcon: Icon(Icons.book_online),
            label: 'Réservations',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
