import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/extensions.dart';
import '../../../../shared/widgets/loading_indicator.dart';
import '../../../../shared/widgets/error_widget.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../providers/booking_provider.dart';
import '../providers/bookings_state.dart';
import '../../domain/entities/booking_entity.dart';

class BookingDetailScreen extends ConsumerStatefulWidget {
  final int bookingId;

  const BookingDetailScreen({
    super.key,
    required this.bookingId,
  });

  @override
  ConsumerState<BookingDetailScreen> createState() => _BookingDetailScreenState();
}

class _BookingDetailScreenState extends ConsumerState<BookingDetailScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(bookingDetailProvider.notifier).getBookingDetails(widget.bookingId),
    );
  }

  void _showCancelDialog(Booking booking) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        title: const Text(
          'Annuler la réservation',
          style: TextStyle(color: AppColors.primary),
        ),
        content: Text(
          'Êtes-vous sûr de vouloir annuler cette réservation ?',
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: AppColors.textPrimary,
              ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Non',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ref.read(bookingDetailProvider.notifier).cancelBooking(booking.id);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            child: const Text(
              'Oui, annuler',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bookingDetailState = ref.watch(bookingDetailProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: _buildBody(bookingDetailState),
    );
  }

  Widget _buildBody(BookingDetailState state) {
    return switch (state) {
      BookingDetailInitial() => const SizedBox.shrink(),
      BookingDetailLoading() => const LoadingIndicator(
          message: 'Chargement...',
        ),
      BookingDetailLoaded(booking: final booking) => _buildDetail(booking),
      BookingDetailError(message: final message) => ErrorStateWidget(
          title: 'Erreur',
          message: message,
          onRetry: () => ref
              .read(bookingDetailProvider.notifier)
              .getBookingDetails(widget.bookingId),
        ),
    };
  }

  Widget _buildDetail(Booking booking) {
    return CustomScrollView(
      slivers: [
        // App Bar avec image
        _buildSliverAppBar(booking),

        // Contenu
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Badge de statut
                _buildStatusBadge(booking.status),

                const SizedBox(height: 20),

                // Code QR
                _buildQRCode(booking),

                const SizedBox(height: 24),

                // Infos réservation
                _buildBookingInfo(booking),

                const SizedBox(height: 24),

                // Paiement
                _buildPaymentInfo(booking),

                const SizedBox(height: 24),

                // Notes
                if (booking.notes != null && booking.notes!.isNotEmpty)
                  _buildNotes(booking),

                const SizedBox(height: 24),

                // Bouton annuler
                if (!booking.isCancelled && booking.isPending)
                  CustomButton(
                    text: 'Annuler la réservation',
                    onPressed: () => _showCancelDialog(booking),
                    type: ButtonType.outlined,
                    color: AppColors.error,
                    icon: Icons.cancel,
                  ),

                const SizedBox(height: 100),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSliverAppBar(Booking booking) {
    return SliverAppBar(
      expandedHeight: 200,
      pinned: true,
      backgroundColor: AppColors.background,
      iconTheme: const IconThemeData(color: AppColors.primary),
      flexibleSpace: FlexibleSpaceBar(
        title: Text(
          booking.room?.name ?? 'Chambre ${booking.roomId}',
          style: const TextStyle(
            color: AppColors.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        background: Stack(
          fit: StackFit.expand,
          children: [
            if (booking.room?.firstImage != null)
              CachedNetworkImage(
                imageUrl: booking.room!.firstImage!,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: AppColors.surfaceDark,
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppColors.surfaceDark,
                  child: const Icon(Icons.image_not_supported, size: 50),
                ),
              )
            else
              Container(
                color: AppColors.surfaceDark,
                child: const Icon(Icons.hotel, size: 80, color: AppColors.primary),
              ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    AppColors.background.withOpacity(0.8),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusBadge(BookingStatus status) {
    Color backgroundColor;
    IconData icon;

    switch (status) {
      case BookingStatus.confirmed:
      case BookingStatus.fullyPaid:
        backgroundColor = AppColors.success;
        icon = Icons.check_circle;
        break;
      case BookingStatus.partiallyPaid:
        backgroundColor = AppColors.primary;
        icon = Icons.hourglass_bottom;
        break;
      case BookingStatus.pending:
        backgroundColor = AppColors.warning;
        icon = Icons.pending;
        break;
      case BookingStatus.cancelled:
        backgroundColor = AppColors.error;
        icon = Icons.cancel;
        break;
      default:
        backgroundColor = AppColors.textSecondary;
        icon = Icons.info;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: backgroundColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: backgroundColor),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: backgroundColor, size: 20),
          const SizedBox(width: 8),
          Text(
            status.label,
            style: TextStyle(
              color: backgroundColor,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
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
              size: 180,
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Détails de la réservation',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16),
          _buildInfoRow(
            icon: Icons.calendar_today,
            label: 'Date d\'arrivée',
            value: booking.checkIn.formatDateLong(),
          ),
          const Divider(height: 24, color: AppColors.border),
          _buildInfoRow(
            icon: Icons.event,
            label: 'Date de départ',
            value: booking.checkOut.formatDateLong(),
          ),
          const Divider(height: 24, color: AppColors.border),
          _buildInfoRow(
            icon: Icons.nights_stay,
            label: 'Nombre de nuits',
            value: '${booking.numberOfNights} ${booking.numberOfNights > 1 ? "nuits" : "nuit"}',
          ),
          const Divider(height: 24, color: AppColors.border),
          _buildInfoRow(
            icon: Icons.person,
            label: 'Réservé par',
            value: booking.user?.fullName ?? 'Non disponible',
          ),
          const Divider(height: 24, color: AppColors.border),
          _buildInfoRow(
            icon: Icons.access_time,
            label: 'Créée le',
            value: booking.createdAt.formatDateTime(),
          ),
        ],
      ),
    );
  }

  Widget _buildPaymentInfo(Booking booking) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: AppColors.goldGradient,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Informations de paiement',
            style: TextStyle(
              color: Colors.black,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Prix total',
                style: TextStyle(color: Colors.black87, fontSize: 16),
              ),
              Text(
                booking.totalPrice.toInt().formatCurrency(),
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Montant payé',
                style: TextStyle(color: Colors.black87, fontSize: 16),
              ),
              Text(
                booking.amountPaid.toInt().formatCurrency(),
                style: const TextStyle(
                  color: Colors.black,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          if (!booking.isFullyPaid) ...[
            const SizedBox(height: 8),
            const Divider(color: Colors.black26),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Reste à payer',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  booking.remainingAmount.toInt().formatCurrency(),
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: booking.paymentPercentage / 100,
            backgroundColor: Colors.black12,
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.black),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          const SizedBox(height: 4),
          Text(
            '${booking.paymentPercentage.toStringAsFixed(0)}% payé',
            style: const TextStyle(
              color: Colors.black87,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotes(Booking booking) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.notes, color: AppColors.primary, size: 20),
              const SizedBox(width: 8),
              Text(
                'Notes',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            booking.notes!,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textPrimary,
                ),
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
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ),
        Flexible(
          child: Text(
            value,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
            textAlign: TextAlign.end,
          ),
        ),
      ],
    );
  }
}