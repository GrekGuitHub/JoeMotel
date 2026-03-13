import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../providers/promoter_provider.dart';
import '../providers/promoters_state.dart';
import '../../domain/entities/promoter_entity.dart';

class PromoterDashboardScreen extends ConsumerStatefulWidget {
  const PromoterDashboardScreen({super.key});

  @override
  ConsumerState<PromoterDashboardScreen> createState() =>
      _PromoterDashboardScreenState();
}

class _PromoterDashboardScreenState
    extends ConsumerState<PromoterDashboardScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(promoterProfileProvider.notifier).getPromoterProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final promoterProfileState = ref.watch(promoterProfileProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Espace Promoteur'),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
        elevation: 0,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, AppRouter.home);
            },
            icon: const Icon(Icons.home_outlined),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(promoterProfileProvider.notifier).refresh();
        },
        color: AppColors.primary,
        backgroundColor: AppColors.surface,
        child: _buildBody(promoterProfileState),
      ),
    );
  }

  Widget _buildBody(PromoterProfileState state) {
    return switch (state) {
      PromoterProfileInitial() => const SizedBox.shrink(),
      PromoterProfileLoading() => const LoadingIndicator(
          message: 'Chargement...',
        ),
      PromoterProfileLoaded(promoter: final promoter) =>
        _buildDashboard(promoter),
      PromoterProfileError(message: final message) => ErrorStateWidget(
          title: 'Erreur',
          message: message,
          onRetry: () =>
              ref.read(promoterProfileProvider.notifier).refresh(),
        ),
    };
  }

  Widget _buildDashboard(Promoter promoter) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header avec badge
          _buildHeader(promoter),

          const SizedBox(height: 24),

          // Code promo card
          _buildPromoCodeCard(promoter),

          const SizedBox(height: 24),

          // Statistiques
          _buildStatsCards(promoter),

          const SizedBox(height: 24),

          // Actions rapides
          _buildQuickActions(),

          const SizedBox(height: 24),

          // Informations
          _buildInfoCard(promoter),
        ],
      ),
    );
  }

  Widget _buildHeader(Promoter promoter) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.goldGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(
              promoter.vehicleType == 'taxi'
                  ? Icons.local_taxi
                  : Icons.two_wheeler,
              color: Colors.white,
              size: 30,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Promoteur Vérifié',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  promoter.vehicleTypeLabel,
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.verified,
            color: Colors.black,
            size: 32,
          ),
        ],
      ),
    );
  }

  Widget _buildPromoCodeCard(Promoter promoter) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary, width: 2),
      ),
      child: Column(
        children: [
          Text(
            'Votre Code Promo',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),

          const SizedBox(height: 16),

          // QR Code
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: QrImageView(
              data: promoter.promoCode,
              version: QrVersions.auto,
              size: 180,
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
            ),
          ),

          const SizedBox(height: 16),

          // Code
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              gradient: AppColors.goldGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              promoter.promoCode,
              style: const TextStyle(
                color: Colors.black,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                letterSpacing: 4,
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Bouton partager
          ElevatedButton.icon(
            onPressed: () {
              // TODO: Partager le code
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Partage du code à venir'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
            icon: const Icon(Icons.share, color: Colors.black),
            label: const Text(
              'Partager mon code',
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsCards(Promoter promoter) {
    return Column(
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
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                icon: Icons.people,
                label: 'Clients',
                value: promoter.totalReferrals.toString(),
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                icon: Icons.confirmation_number,
                label: 'Réservations',
                value: promoter.totalBookings.toString(),
                color: AppColors.success,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                icon: Icons.payments,
                label: 'Total gagné',
                value: promoter.totalEarnings > 0
                    ? '${(promoter.totalEarnings / 1000).toStringAsFixed(0)}K'
                    : '0',
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                icon: Icons.pending,
                label: 'En attente',
                value: promoter.pendingEarnings > 0
                    ? '${(promoter.pendingEarnings / 1000).toStringAsFixed(0)}K'
                    : '0',
                color: AppColors.warning,
              ),
            ),
          ],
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
        border: Border.all(color: color.withOpacity(0.3)),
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

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Actions rapides',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _buildActionCard(
                icon: Icons.people_outline,
                title: 'Mes clients',
                onTap: () {
                  Navigator.pushNamed(context, AppRouter.promoterReferrals);
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildActionCard(
                icon: Icons.account_balance_wallet,
                title: 'Commissions',
                onTap: () {
                  Navigator.pushNamed(context, AppRouter.promoterCommissions);
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildActionCard({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary.withOpacity(0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 32),
            const SizedBox(height: 8),
            Text(
              title,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(Promoter promoter) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Informations',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          _buildInfoRow(
            icon: Icons.drive_eta,
            label: 'Type',
            value: promoter.vehicleTypeLabel,
          ),
          if (promoter.vehicleNumber != null) ...[
            const Divider(height: 24, color: AppColors.border),
            _buildInfoRow(
              icon: Icons.confirmation_number,
              label: 'Numéro',
              value: promoter.vehicleNumber!,
            ),
          ],
          const Divider(height: 24, color: AppColors.border),
          _buildInfoRow(
            icon: Icons.percent,
            label: 'Taux de commission',
            value: '${promoter.commissionRate.toStringAsFixed(0)}%',
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 14,
            ),
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 14,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}