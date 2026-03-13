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

class PromoterCommissionsScreen extends ConsumerStatefulWidget {
  const PromoterCommissionsScreen({super.key});

  @override
  ConsumerState<PromoterCommissionsScreen> createState() =>
      _PromoterCommissionsScreenState();
}

class _PromoterCommissionsScreenState
    extends ConsumerState<PromoterCommissionsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(commissionsProvider.notifier).getPromoterCommissions();
    });
  }

  @override
  Widget build(BuildContext context) {
    final commissionsState = ref.watch(commissionsProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: 'Mes Commissions',
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(commissionsProvider.notifier).refresh(),
        color: AppColors.primary,
        backgroundColor: AppColors.surface,
        child: Column(
          children: [
            // Stats header
            _buildStatsHeader(commissionsState),
            
            // Liste
            Expanded(
              child: _buildBody(commissionsState),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsHeader(CommissionsState state) {
    if (state is! CommissionsLoaded) {
      return const SizedBox.shrink();
    }

    final commissions = state.commissions;
    final totalAmount = commissions.fold(
      0.0,
      (sum, c) => sum + c.commissionAmount,
    );
    final pendingAmount = commissions
        .where((c) => c.status == CommissionStatus.pending)
        .fold(0.0, (sum, c) => sum + c.commissionAmount);
    final paidAmount = commissions
        .where((c) => c.status == CommissionStatus.paid)
        .fold(0.0, (sum, c) => sum + c.commissionAmount);

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.goldGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  label: 'Total',
                  value: totalAmount.toInt().formatCurrency(),
                ),
              ),
              Container(
                width: 1,
                height: 40,
                color: Colors.black26,
              ),
              Expanded(
                child: _buildStatItem(
                  label: 'En attente',
                  value: pendingAmount.toInt().formatCurrency(),
                ),
              ),
            ],
          ),
          const Divider(height: 24, color: Colors.black26),
          _buildStatItem(
            label: 'Payé',
            value: paidAmount.toInt().formatCurrency(),
            isBig: true,
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem({
    required String label,
    required String value,
    bool isBig = false,
  }) {
    return Column(
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 12,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: Colors.black,
            fontSize: isBig ? 24 : 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildBody(CommissionsState state) {
    return switch (state) {
      CommissionsInitial() => const SizedBox.shrink(),
      CommissionsLoading() => const LoadingIndicator(
          message: 'Chargement...',
        ),
      CommissionsLoaded(commissions: final commissions) =>
        commissions.isEmpty
            ? const EmptyStateWidget(
                title: 'Aucune commission',
                message: 'Vous n\'avez pas encore généré de commissions',
                icon: Icons.account_balance_wallet_outlined,
              )
            : _buildCommissionsList(commissions),
      CommissionsError(message: final message) => ErrorStateWidget(
          title: 'Erreur',
          message: message,
          onRetry: () => ref.read(commissionsProvider.notifier).refresh(),
        ),
    };
  }

  Widget _buildCommissionsList(List<Referral> commissions) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: commissions.length,
      itemBuilder: (context, index) {
        final commission = commissions[index];
        return _buildCommissionCard(commission);
      },
    );
  }

  Widget _buildCommissionCard(Referral commission) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: commission.isPaid
              ? AppColors.success.withOpacity(0.3)
              : AppColors.primary.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Montant
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Commission',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    commission.commissionAmount.toInt().formatCurrency(),
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              // Badge statut
              _buildStatusBadge(commission.status),
            ],
          ),

          const SizedBox(height: 16),

          // Client
          Row(
            children: [
              const Icon(
                Icons.person,
                size: 16,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  commission.user?.fullName ?? 'Client',
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),

          if (commission.booking != null) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.confirmation_number,
                  size: 16,
                  color: AppColors.textSecondary,
                ),
                const SizedBox(width: 8),
                Text(
                  'Réservation: ${commission.booking!.bookingCode}',
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ],

          const Divider(height: 24, color: AppColors.border),

          // Dates
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.calendar_today,
                    size: 14,
                    color: AppColors.textTertiary,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    'Créée le ${commission.createdAt.formatDate()}',
                    style: const TextStyle(
                      color: AppColors.textTertiary,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
              if (commission.paidAt != null)
                Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      size: 14,
                      color: AppColors.success,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Payée le ${commission.paidAt!.formatDate()}',
                      style: const TextStyle(
                        color: AppColors.success,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusBadge(CommissionStatus status) {
    Color color;
    IconData icon;

    switch (status) {
      case CommissionStatus.paid:
        color = AppColors.success;
        icon = Icons.check_circle;
        break;
      case CommissionStatus.pending:
        color = AppColors.warning;
        icon = Icons.pending;
        break;
      case CommissionStatus.cancelled:
        color = AppColors.error;
        icon = Icons.cancel;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 6),
          Text(
            status.label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}