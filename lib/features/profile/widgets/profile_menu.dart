import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../../auth/presentation/providers/auth_provider.dart';
import '../../auth/presentation/providers/auth_state.dart';

class ProfileMenu extends ConsumerWidget {
  const ProfileMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final isPromoter = authState is AuthAuthenticated && authState.user.isPromoter;

    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Menu',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          
          const SizedBox(height: 16),
          
          //NOUVEAU - Si l'utilisateur est promoteur, afficher l'accès à l'espace promoteur
       
            _buildPromoterAccessCard(context),
            const SizedBox(height: 16),
         
          
          // Menu items normaux
          _buildMenuItem(
            context,
            icon: Icons.person_outline,
            title: 'Modifier le profil',
            subtitle: 'Informations personnelles',
            onTap: () {
              Navigator.pushNamed(context, AppRouter.editProfile);
            },
          ),
          
          const SizedBox(height: 12),
          
          _buildMenuItem(
            context,
            icon: Icons.lock_outline,
            title: 'Mot de passe',
            subtitle: 'Changer votre mot de passe',
            onTap: () {
              Navigator.pushNamed(context, AppRouter.changePassword);
            },
          ),
          
          const SizedBox(height: 12),
          
          _buildMenuItem(
            context,
            icon: Icons.history,
            title: 'Historique',
            subtitle: 'Vos réservations passées',
            onTap: () {
              Navigator.pushNamed(context, AppRouter.bookingsList);
            },
          ),
          
          const SizedBox(height: 12),
          
          _buildMenuItem(
            context,
            icon: Icons.notifications_outlined,
            title: 'Notifications',
            subtitle: 'Gérer les notifications',
            onTap: () {
              Navigator.pushNamed(context, AppRouter.setting);
            },
          ),
          
          const SizedBox(height: 12),
          
          _buildMenuItem(
            context,
            icon: Icons.help_outline,
            title: 'Aide',
            subtitle: 'Centre d\'aide et FAQ',
            onTap: () {
              // TODO: Navigate to help
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Centre d\'aide à venir'),
                  backgroundColor: AppColors.primary,
                ),
              );
            },
          ),
          
          const SizedBox(height: 12),
          
          _buildMenuItem(
            context,
            icon: Icons.info_outline,
            title: 'À propos',
            subtitle: 'Version et informations',
            onTap: () {
              // TODO: Navigate to about
              showAboutDialog(
                context: context,
                applicationName: 'Joe & Joe Motel',
                applicationVersion: '1.0.0',
                applicationLegalese: '© 2026 Joe & Joe Motel',
              );
            },
          ),
        ],
      ),
    );
  }

  // ✅ NOUVEAU - Card d'accès à l'espace promoteur
  Widget _buildPromoterAccessCard(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, AppRouter.promoterDashboard);
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: AppColors.goldGradient,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.3),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.local_taxi,
                color: Colors.white,
                size: 30,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Espace Promoteur',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Voir mon code promo et mes commissions',
                    style: TextStyle(
                      color: Colors.black87,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: Colors.black,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.3),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: AppColors.primary,
                size: 24,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              color: AppColors.textTertiary,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}