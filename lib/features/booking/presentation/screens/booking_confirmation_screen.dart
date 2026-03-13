import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../providers/booking_provider.dart';
import '../providers/bookings_state.dart';
import '../../domain/entities/booking_entity.dart';

class BookingConfirmationScreen extends ConsumerStatefulWidget {
  final int bookingId;

  const BookingConfirmationScreen({
    super.key,
    required this.bookingId,
  });

  @override
  ConsumerState<BookingConfirmationScreen> createState() =>
      _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState
    extends ConsumerState<BookingConfirmationScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(bookingDetailProvider.notifier).getBookingDetails(widget.bookingId),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bookingDetailState = ref.watch(bookingDetailProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _buildBody(bookingDetailState),
      ),
    );
  }

  Widget _buildBody(BookingDetailState state) {
    return switch (state) {
      BookingDetailInitial() => const SizedBox.shrink(),
      BookingDetailLoading() => const LoadingIndicator(
          message: 'Chargement...',
        ),
      BookingDetailLoaded(booking: final booking) =>
        _buildConfirmation(booking),
      BookingDetailError(message: final message) => ErrorStateWidget(
          title: 'Erreur',
          message: message,
          onRetry: () => ref
              .read(bookingDetailProvider.notifier)
              .getBookingDetails(widget.bookingId),
        ),
    };
  }

  Widget _buildConfirmation(Booking booking) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          const SizedBox(height: 20),

          // Icône succès
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: AppColors.success.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle,
              size: 60,
              color: AppColors.success,
            ),
          ),

          const SizedBox(height: 24),

          // Titre
          Text(
            'Réservation Confirmée !',
            style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 8),

          Text(
            'Votre réservation a été créée avec succès',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textSecondary,
                ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 32),

          // Code QR
          _buildQRCode(booking),

          const SizedBox(height: 32),

          // Infos réservation
          _buildBookingInfo(booking),

          const SizedBox(height: 32),

          // Instructions
          _buildInstructions(),

          const SizedBox(height: 32),

          // Boutons
          CustomButton(
            text: 'Voir mes réservations',
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRouter.bookingsList,
                (route) => route.settings.name == AppRouter.home,
              );
            },
            icon: Icons.list_alt,
          ),

          const SizedBox(height: 12),

          CustomButton(
            text: 'Retour à l\'accueil',
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                AppRouter.home,
                (route) => false,
              );
            },
            type: ButtonType.outlined,
            icon: Icons.home,
          ),
        ],
      ),
    );
  }

  Widget _buildQRCode(Booking booking) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary, width: 2),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: QrImageView(
              data: booking.bookingCode,
              version: QrVersions.auto,
              size: 200,
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Code de réservation',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            booking.bookingCode,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildBookingInfo(Booking booking) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Column(
        children: [
          _buildInfoRow(
            icon: Icons.hotel,
            label: 'Chambre',
            value: booking.room?.name ?? 'Chambre ${booking.roomId}',
          ),
          const Divider(height: 24, color: AppColors.border),
          _buildInfoRow(
            icon: Icons.calendar_today,
            label: 'Arrivée',
            value: booking.checkIn.formatDateLong(),
          ),
          const Divider(height: 24, color: AppColors.border),
          _buildInfoRow(
            icon: Icons.event,
            label: 'Départ',
            value: booking.checkOut.formatDateLong(),
          ),
          const Divider(height: 24, color: AppColors.border),
          _buildInfoRow(
            icon: Icons.nights_stay,
            label: 'Nuits',
            value: '${booking.numberOfNights} ${booking.numberOfNights > 1 ? "nuits" : "nuit"}',
          ),
          const Divider(height: 24, color: AppColors.border),
          _buildInfoRow(
            icon: Icons.payments,
            label: 'Prix total',
            value: booking.totalPrice.toInt().formatCurrency(),
            valueColor: AppColors.primary,
            valueBold: true,
          ),
        ],
      ),
    );
  }

  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
    Color? valueColor,
    bool valueBold = false,
  }) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: valueColor ?? AppColors.textPrimary,
                fontWeight: valueBold ? FontWeight.bold : FontWeight.normal,
              ),
        ),
      ],
    );
  }

  Widget _buildInstructions() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline,
            color: AppColors.primary,
            size: 24,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Instructions importantes',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  '• Présentez ce code QR à la réception lors de votre arrivée\n'
                  '• Un SMS et un email de confirmation vous ont été envoyés\n'
                  '• Le paiement peut être effectué à l\'arrivée ou en ligne',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textPrimary,
                        height: 1.5,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}