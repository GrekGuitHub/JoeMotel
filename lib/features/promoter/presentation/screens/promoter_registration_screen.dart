import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../providers/promoter_provider.dart';
import '../providers/promoters_state.dart';

class PromoterRegistrationScreen extends ConsumerStatefulWidget {
  const PromoterRegistrationScreen({super.key});

  @override
  ConsumerState<PromoterRegistrationScreen> createState() =>
      _PromoterRegistrationScreenState();
}

class _PromoterRegistrationScreenState
    extends ConsumerState<PromoterRegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _vehicleNumberController = TextEditingController();
  final _phoneController = TextEditingController();

  String _vehicleType = 'taxi';

  @override
  void dispose() {
    _vehicleNumberController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _handleRegister() {
    if (!_formKey.currentState!.validate()) return;

    ref.read(createPromoterProvider.notifier).createPromoter(
          vehicleType: _vehicleType,
          vehicleNumber: _vehicleNumberController.text.trim(),
          phoneNumber: _phoneController.text.trim(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final createPromoterState = ref.watch(createPromoterProvider);

    // Listen to state changes
    ref.listen<CreatePromoterState>(createPromoterProvider, (previous, next) {
      if (next is CreatePromoterSuccess) {
        Navigator.pushReplacementNamed(
          context,
          AppRouter.promoterDashboard,
        );
      } else if (next is CreatePromoterError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.message),
            backgroundColor: AppColors.error,
          ),
        );
      }
    });

    final isLoading = createPromoterState is CreatePromoterLoading;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const CustomAppBar(
        title: 'Devenir Promoteur',
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),

              // Header icon
              Center(
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    gradient: AppColors.goldGradient,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.local_taxi,
                    size: 50,
                    color: Colors.black,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              // Titre
              Text(
                'Gagnez des commissions !',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              Text(
                'Parrainez vos clients et recevez une commission sur chaque réservation confirmée.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 32),

              // Info card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.3),
                  ),
                ),
                child: Column(
                  children: [
                    _buildInfoItem(
                      icon: Icons.qr_code,
                      title: 'Code promo unique',
                      subtitle: 'Recevez un code à partager',
                    ),
                    const Divider(height: 24, color: AppColors.border),
                    _buildInfoItem(
                      icon: Icons.people,
                      title: 'Parrainez vos clients',
                      subtitle: 'Ils utilisent votre code',
                    ),
                    const Divider(height: 24, color: AppColors.border),
                    _buildInfoItem(
                      icon: Icons.payments,
                      title: 'Gagnez des commissions',
                      subtitle: 'Sur chaque réservation',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Type de véhicule
              Text(
                'Type de véhicule',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _buildVehicleTypeCard(
                      type: 'taxi',
                      icon: Icons.local_taxi,
                      label: 'Taxi',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildVehicleTypeCard(
                      type: 'moto',
                      icon: Icons.two_wheeler,
                      label: 'Moto-taxi',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              // Numéro de véhicule (optionnel)
              CustomTextField(
                label: 'Numéro de véhicule (optionnel)',
                hint: 'Ex: DLA-1234-AB',
                controller: _vehicleNumberController,
                prefixIcon: const Icon(Icons.drive_eta),
                enabled: !isLoading,
              ),

              const SizedBox(height: 20),

              // Téléphone (optionnel)
              CustomTextField(
                label: 'Téléphone de contact (optionnel)',
                hint: '+237 6XX XX XX XX',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                prefixIcon: const Icon(Icons.phone),
                enabled: !isLoading,
              ),

              const SizedBox(height: 32),

              // Bouton s'inscrire
              CustomButton(
                text: 'Devenir Promoteur',
                onPressed: isLoading ? null : _handleRegister,
                isLoading: isLoading,
                icon: Icons.verified,
              ),

              const SizedBox(height: 16),

              // Terms
              Text(
                'En vous inscrivant, vous acceptez de promouvoir Joe & Joe Motel auprès de vos clients.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textTertiary,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem({
    required IconData icon,
    required String title,
    required String subtitle,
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
                  color: AppColors.textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                subtitle,
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVehicleTypeCard({
    required String type,
    required IconData icon,
    required String label,
  }) {
    final isSelected = _vehicleType == type;

    return GestureDetector(
      onTap: () {
        setState(() {
          _vehicleType = type;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: isSelected ? AppColors.goldGradient : null,
          color: isSelected ? null : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? AppColors.primary
                : AppColors.primary.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 40,
              color: isSelected ? Colors.black : AppColors.primary,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? Colors.black : AppColors.textPrimary,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}