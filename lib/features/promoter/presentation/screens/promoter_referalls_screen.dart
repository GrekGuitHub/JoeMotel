import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/empty_state_widget.dart';
import '../providers/promoter_provider.dart';
import '../providers/promoters_state.dart';
import '../../domain/entities/promoter_entity.dart';

class PromoterReferralsScreen extends ConsumerStatefulWidget {
  const PromoterReferralsScreen({super.key});

  @override
  ConsumerState<PromoterReferralsScreen> createState() =>
      _PromoterReferralsScreenState();
}

class _PromoterReferralsScreenState
    extends ConsumerState<PromoterReferralsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(referralsProvider.notifier).getPromoterReferrals();
    });
  }

  @override
  Widget build(BuildContext context) {
    final referralsState = ref.watch(referralsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: 'Mes Clients Parrainés',
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(referralsProvider.notifier).refresh(),
        color: AppColors.primary,
        backgroundColor: AppColors.surface,
        child: _buildBody(referralsState),
      ),
    );
  }

  Widget _buildBody(ReferralsState state) {
    return switch (state) {
      ReferralsInitial() => const SizedBox.shrink(),
      ReferralsLoading() => const LoadingIndicator(
          message: 'Chargement...',
        ),
      ReferralsLoaded(referrals: final referrals) => referrals.isEmpty
          ? const EmptyStateWidget(
              title: 'Aucun client',
              message: 'Vous n\'avez pas encore parrainé de clients',
              icon: Icons.people_outline,
            )
          : _buildReferralsList(referrals),
      ReferralsError(message: final message) => ErrorStateWidget(
          title: 'Erreur',
          message: message,
          onRetry: () => ref.read(referralsProvider.notifier).refresh(),
        ),
    };
  }

  Widget _buildReferralsList(List<Referral> referrals) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: referrals.length,
      itemBuilder: (context, index) {
        final referral = referrals[index];
        return _buildReferralCard(referral);
      },
    );
  }

  Widget _buildReferralCard(Referral referral) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              // Avatar
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  gradient: AppColors.goldGradient,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    _getInitials(referral.user?.fullName ?? '?'),
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 12),

              // Infos client
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      referral.user?.fullName ?? 'Client',
                      style: const TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      referral.user?.email ?? '',
                      style: const TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),

              // Badge statut
              _buildStatusBadge(referral.status),
            ],
          ),

          if (referral.booking != null) ...[
            const Divider(height: 24, color: AppColors.border),

            // Infos réservation
            Row(
              children: [
                const Icon(
                  Icons.confirmation_number,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Réservation: ${referral.booking!.bookingCode}',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            Row(
              children: [
                const Icon(
                  Icons.payments,
                  size: 16,
                  color: AppColors.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Commission: ${referral.commissionAmount.toInt().formatCurrency()}',
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],

          const SizedBox(height: 8),

          // Date
          Row(
            children: [
              const Icon(
                Icons.access_time,
                size: 14,
                color: AppColors.textTertiary,
              ),
              const SizedBox(width: 4),
              Text(
                'Parrainé le ${referral.createdAt.formatDate()}',
                style: const TextStyle(
                  color: AppColors.textTertiary,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(CommissionStatus status) {
    Color color;
    switch (status) {
      case CommissionStatus.paid:
        color = AppColors.success;
        break;
      case CommissionStatus.pending:
        color = AppColors.warning;
        break;
      case CommissionStatus.cancelled:
        color = AppColors.error;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Text(
        status.label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  String _getInitials(String fullName) {
    if (fullName.isEmpty || fullName == '?') return '?';
    final names = fullName.split(' ');
    if (names.length >= 2) {
      return '${names[0][0]}${names[1][0]}'.toUpperCase();
    }
    return fullName[0].toUpperCase();
  }
}