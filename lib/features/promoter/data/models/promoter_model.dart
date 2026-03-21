import '../../domain/entities/promoter_entity.dart';

class PromoterModel extends Promoter {
  PromoterModel({
    required super.id,
    required super.userId,
    required super.promoCode,
    required super.vehicleType,
    super.vehicleNumber,
    super.phoneNumber,
    required super.commissionRate,
    required super.totalEarnings,
    required super.pendingEarnings,
    required super.paidEarnings,
    required super.totalReferrals,
    required super.totalBookings,
    required super.isActive,
    required super.createdAt,
    super.updatedAt,
    super.user,
  });

  factory PromoterModel.fromJson(Map<String, dynamic> json) {
    return PromoterModel(
      id: json['id'] as int,
      userId: json['user_id'] as int,
      promoCode: json['promo_code'] as String,
      vehicleType: json['vehicle_type'] as String,
      vehicleNumber: json['vehicle_number'] as String?,
      phoneNumber: json['phone_number'] as String? ?? json['phone'] as String?,
      commissionRate: (json['commission_rate'] as num).toDouble(),
      totalEarnings: (json['total_earnings'] as num? ?? 0).toDouble(),
      pendingEarnings: (json['pending_earnings'] as num? ?? 0).toDouble(),
      paidEarnings: (json['paid_earnings'] as num? ?? 0).toDouble(),
      totalReferrals: json['total_referrals'] as int? ?? 0,
      totalBookings: json['total_bookings'] as int? ?? 0,
      isActive: json['is_active'] as bool? ?? true,
      createdAt: DateTime.parse(json['created_at'] as String),
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
      user: json['user'] != null
          ? PromoterUserModel.fromJson(json['user'] as Map<String, dynamic>)
          : null,
    );
  }

  Promoter toEntity() {
    return Promoter(
      id: id,
      userId: userId,
      promoCode: promoCode,
      vehicleType: vehicleType,
      vehicleNumber: vehicleNumber,
      phoneNumber: phoneNumber,
      commissionRate: commissionRate,
      totalEarnings: totalEarnings,
      pendingEarnings: pendingEarnings,
      paidEarnings: paidEarnings,
      totalReferrals: totalReferrals,
      totalBookings: totalBookings,
      isActive: isActive,
      createdAt: createdAt,
      updatedAt: updatedAt,
      user: user,
    );
  }
}

class PromoterUserModel extends PromoterUser {
  PromoterUserModel({
    required super.id,
    required super.fullName,
    required super.email,
    required super.phone,
  });

  factory PromoterUserModel.fromJson(Map<String, dynamic> json) {
    return PromoterUserModel(
      id: json['id'] as int,
      fullName: json['full_name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
    );
  }
}

class ReferralModel extends Referral {
  ReferralModel({
    required super.id,
    required super.promoterId,
    required super.userId,
    super.bookingId,
    required super.commissionAmount,
    required super.status,
    required super.createdAt,
    super.paidAt,
    super.user,
    super.booking,
  });

  factory ReferralModel.fromJson(Map<String, dynamic> json) {
    return ReferralModel(
      id: json['id'] as int,
      promoterId: json['promoter_id'] as int,
      userId: json['user_id'] as int,
      bookingId: json['booking_id'] as int?,
      commissionAmount: (json['commission_amount'] as num).toDouble(),
      status: _statusFromString(json['status'] as String),
      createdAt: DateTime.parse(json['created_at'] as String),
      paidAt: json['paid_at'] != null
          ? DateTime.parse(json['paid_at'] as String)
          : null,
      user: json['user'] != null
          ? ReferralUserModel.fromJson(json['user'] as Map<String, dynamic>)
          : null,
      booking: json['booking'] != null
          ? ReferralBookingModel.fromJson(
              json['booking'] as Map<String, dynamic>)
          : null,
    );
  }

  static CommissionStatus _statusFromString(String status) {
    switch (status) {
      case 'pending':
        return CommissionStatus.pending;
      case 'paid':
        return CommissionStatus.paid;
      case 'cancelled':
        return CommissionStatus.cancelled;
      default:
        return CommissionStatus.pending;
    }
  }

  Referral toEntity() {
    return Referral(
      id: id,
      promoterId: promoterId,
      userId: userId,
      bookingId: bookingId,
      commissionAmount: commissionAmount,
      status: status,
      createdAt: createdAt,
      paidAt: paidAt,
      user: user,
      booking: booking,
    );
  }
}

class ReferralUserModel extends ReferralUser {
  ReferralUserModel({
    required super.id,
    required super.fullName,
    required super.email,
    required super.phone,
  });

  factory ReferralUserModel.fromJson(Map<String, dynamic> json) {
    return ReferralUserModel(
      id: json['id'] as int,
      fullName: json['full_name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
    );
  }
}

class ReferralBookingModel extends ReferralBooking {
  ReferralBookingModel({
    required super.id,
    super.bookingCode,  // ✅ CHANGÉ: optionnel maintenant
    required super.totalPrice,
    required super.status,
  });

  factory ReferralBookingModel.fromJson(Map<String, dynamic> json) {
    return ReferralBookingModel(
      id: json['id'] as int,
      bookingCode: json['booking_code'] as String? ?? json['code'] as String?,  // ✅ CORRIGÉ: gérer les deux null
      totalPrice: (json['total_price'] as num? ?? json['total_amount'] as num).toDouble(),
      status: json['status'] as String,
    );
  }
}

// Request pour créer un promoteur
class CreatePromoterRequest {
  final String vehicleType;
  final String? vehicleNumber;
  final String? phoneNumber;

  CreatePromoterRequest({
    required this.vehicleType,
    this.vehicleNumber,
    this.phoneNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      'vehicle_type': vehicleType,
      if (vehicleNumber != null && vehicleNumber!.isNotEmpty)
        'vehicle_number': vehicleNumber,
      if (phoneNumber != null && phoneNumber!.isNotEmpty)
        'phone_number': phoneNumber,
    };
  }
}