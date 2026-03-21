class Promoter {
  final int id;
  final int userId;
  final String promoCode;
  final String vehicleType;
  final String? vehicleNumber;
  final String? phoneNumber;
  final double commissionRate;
  final double totalEarnings;
  final double pendingEarnings;
  final double paidEarnings;
  final int totalReferrals;
  final int totalBookings;
  final bool isActive;
  final DateTime createdAt;
  final DateTime? updatedAt;

  // Relations
  final PromoterUser? user;

  Promoter({
    required this.id,
    required this.userId,
    required this.promoCode,
    required this.vehicleType,
    this.vehicleNumber,
    this.phoneNumber,
    required this.commissionRate,
    required this.totalEarnings,
    required this.pendingEarnings,
    required this.paidEarnings,
    required this.totalReferrals,
    required this.totalBookings,
    required this.isActive,
    required this.createdAt,
    this.updatedAt,
    this.user,
  });

  // Helpers
  bool get hasEarnings => totalEarnings > 0;
  bool get hasPendingEarnings => pendingEarnings > 0;
  String get vehicleTypeLabel => vehicleType == 'taxi' ? 'Taxi' : 'Moto-taxi';
}

// User simplifié pour la relation
class PromoterUser {
  final int id;
  final String fullName;
  final String email;
  final String phone;

  PromoterUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
  });
}

// Parrainage (Referral)
class Referral {
  final int id;
  final int promoterId;
  final int userId;
  final int? bookingId;
  final double commissionAmount;
  final CommissionStatus status;
  final DateTime createdAt;
  final DateTime? paidAt;

  // Relations
  final ReferralUser? user;
  final ReferralBooking? booking;

  Referral({
    required this.id,
    required this.promoterId,
    required this.userId,
    this.bookingId,
    required this.commissionAmount,
    required this.status,
    required this.createdAt,
    this.paidAt,
    this.user,
    this.booking,
  });

  bool get isPaid => status == CommissionStatus.paid;
  bool get isPending => status == CommissionStatus.pending;
}

// Statut commission
enum CommissionStatus {
  pending,
  paid,
  cancelled;

  String get label {
    switch (this) {
      case CommissionStatus.pending:
        return 'En attente';
      case CommissionStatus.paid:
        return 'Payée';
      case CommissionStatus.cancelled:
        return 'Annulée';
    }
  }
}

// User du parrainage
class ReferralUser {
  final int id;
  final String fullName;
  final String email;
  final String phone;

  ReferralUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
  });
}

class ReferralBooking {
  final int id;
  final String? bookingCode;  // ✅ CHANGÉ: String? au lieu de String
  final double totalPrice;
  final String status;
 
  ReferralBooking({
    required this.id,
    this.bookingCode,  // ✅ CHANGÉ: optionnel
    required this.totalPrice,
    required this.status,
  });
}