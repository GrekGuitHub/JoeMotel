import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../booking/presentation/providers/booking_provider.dart';
import '../../booking/presentation/providers/bookings_state.dart';
import '../../booking/domain/entities/booking_entity.dart';

class ProfileStats extends ConsumerWidget {
  const ProfileStats({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookingsState = ref.watch(bookingsProvider);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: _buildStatsContent(bookingsState),
    );
  }

  Widget _buildStatsContent(BookingsState state) {
    if (state is BookingsLoaded) {
      return _buildStatsCards(state.bookings);
    }
    return _buildEmptyStats();
  }

  Widget _buildStatsCards(List<Booking> bookings) {
    final totalBookings = bookings.length;
    final completedBookings = bookings
        .where((b) => b.status == BookingStatus.completed || 
                      b.status == BookingStatus.checkedOut)
        .length;
    final totalSpent = bookings
        .where((b) => b.status != BookingStatus.cancelled)
        .fold(0.0, (sum, b) => sum + b.amountPaid);

    return Row(
      children: [
        Expanded(
          child: _buildStatCard(
            icon: Icons.confirmation_number,
            label: 'Réservations',
            value: totalBookings.toString(),
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.check_circle,
            label: 'Complétées',
            value: completedBookings.toString(),
            color: AppColors.success,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.payments,
            label: 'Dépensé',
            value: totalSpent > 0 
                ? '${(totalSpent / 1000).toStringAsFixed(0)}K'
                : '0',
            color: AppColors.primary,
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
            icon: Icons.confirmation_number,
            label: 'Réservations',
            value: '0',
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.check_circle,
            label: 'Complétées',
            value: '0',
            color: AppColors.success,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatCard(
            icon: Icons.payments,
            label: 'Dépensé',
            value: '0',
            color: AppColors.primary,
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(0.3),
        ),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 11,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}