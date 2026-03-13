import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../booking/presentation/providers/booking_provider.dart';
import '../../booking/presentation/providers/bookings_state.dart';
import '../../booking/domain/entities/booking_entity.dart';

class HomeStats extends ConsumerWidget {
  const HomeStats({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookingsState = ref.watch(bookingsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Mes statistiques',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          _buildStatsContent(bookingsState),
        ],
      ),
    );
  }

  Widget _buildStatsContent(BookingsState state) {
    if (state is BookingsLoaded) {
      return _buildStatsCards(state.bookings);
    }
    return _buildEmptyStats();
  }

  Widget _buildStatsCards(List<Booking> bookings) {
    final activeBookings = bookings.where((b) => 
      b.status == BookingStatus.confirmed || 
      b.status == BookingStatus.fullyPaid ||
      b.status == BookingStatus.partiallyPaid
    ).length;

    final nextBooking = _getNextBooking(bookings);

    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            icon: Icons.calendar_month,
            title: 'Réservations',
            value: '$activeBookings',
            subtitle: 'Active${activeBookings > 1 ? "s" : ""}',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: nextBooking != null
              ? _buildNextBookingCard(nextBooking)
              : _buildStatCard(
                  icon: Icons.hotel,
                  title: 'Prochain séjour',
                  value: '-',
                  subtitle: 'Aucun prévu',
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyStats() {
    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            icon: Icons.calendar_month,
            title: 'Réservations',
            value: '0',
            subtitle: 'Active',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.hotel,
            title: 'Prochain séjour',
            value: '-',
            subtitle: 'Aucun prévu',
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String title,
    required String value,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.goldGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: Colors.black87, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.black87,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(
              color: Colors.black,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNextBookingCard(Booking booking) {
    final daysUntil = booking.checkIn.difference(DateTime.now()).inDays;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.upcoming, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Prochain séjour',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            daysUntil > 0 ? 'Dans $daysUntil j' : 'Aujourd\'hui',
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            booking.checkIn.formatDate(),
            style: const TextStyle(
              color: AppColors.textTertiary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Booking? _getNextBooking(List<Booking> bookings) {
    final now = DateTime.now();
    final upcomingBookings = bookings.where((b) => 
      b.checkIn.isAfter(now) && 
      (b.status == BookingStatus.confirmed || 
       b.status == BookingStatus.fullyPaid ||
       b.status == BookingStatus.partiallyPaid)
    ).toList();

    if (upcomingBookings.isEmpty) return null;

    upcomingBookings.sort((a, b) => a.checkIn.compareTo(b.checkIn));
    return upcomingBookings.first;
  }
}