import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

class MotelInfoCard extends StatelessWidget {
  const MotelInfoCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Informations utiles',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.primary.withOpacity(0.3),
              ),
            ),
            child: Column(
              children: [
                _buildInfoRow(
                  icon: Icons.location_on,
                  title: 'Adresse',
                  value: 'Bonabéry, Douala (4e arrondissement)',
                ),
                const Divider(height: 24, color: AppColors.border),
                _buildInfoRow(
                  icon: Icons.access_time,
                  title: 'Check-in',
                  value: '14:00',
                ),
                const Divider(height: 24, color: AppColors.border),
                _buildInfoRow(
                  icon: Icons.access_time_filled,
                  title: 'Check-out',
                  value: '12:00',
                ),
                const Divider(height: 24, color: AppColors.border),
                _buildInfoRow(
                  icon: Icons.phone,
                  title: 'Téléphone',
                  value: '+237 6XX XX XX XX',
                ),
                const Divider(height: 24, color: AppColors.border),
                _buildServicesRow(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildServicesRow() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.star, color: AppColors.primary, size: 20),
            ),
            const SizedBox(width: 12),
            const Text(
              'Services disponibles',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 12,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            _buildServiceChip(Icons.wifi, 'Wi-Fi'),
            _buildServiceChip(Icons.ac_unit, 'Climatisation'),
            _buildServiceChip(Icons.tv, 'Télévision'),
            _buildServiceChip(Icons.local_parking, 'Parking'),
            _buildServiceChip(Icons.restaurant, 'Restaurant'),
            _buildServiceChip(Icons.local_laundry_service, 'Blanchisserie'),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.backgroundDark,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.primary, size: 14),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: AppColors.textPrimary,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}