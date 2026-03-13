import '../../domain/entities/promoter_entity.dart';

// Promoter Profile State
sealed class PromoterProfileState {}

class PromoterProfileInitial extends PromoterProfileState {}

class PromoterProfileLoading extends PromoterProfileState {}

class PromoterProfileLoaded extends PromoterProfileState {
  final Promoter promoter;
  
  PromoterProfileLoaded(this.promoter);
}

class PromoterProfileError extends PromoterProfileState {
  final String message;
  
  PromoterProfileError(this.message);
}

// Create Promoter State
sealed class CreatePromoterState {}

class CreatePromoterInitial extends CreatePromoterState {}

class CreatePromoterLoading extends CreatePromoterState {}

class CreatePromoterSuccess extends CreatePromoterState {
  final Promoter promoter;
  
  CreatePromoterSuccess(this.promoter);
}

class CreatePromoterError extends CreatePromoterState {
  final String message;
  
  CreatePromoterError(this.message);
}

// Referrals State
sealed class ReferralsState {}

class ReferralsInitial extends ReferralsState {}

class ReferralsLoading extends ReferralsState {}

class ReferralsLoaded extends ReferralsState {
  final List<Referral> referrals;
  
  ReferralsLoaded(this.referrals);
}

class ReferralsError extends ReferralsState {
  final String message;
  
  ReferralsError(this.message);
}

// Commissions State
sealed class CommissionsState {}

class CommissionsInitial extends CommissionsState {}

class CommissionsLoading extends CommissionsState {}

class CommissionsLoaded extends CommissionsState {
  final List<Referral> commissions;
  
  CommissionsLoaded(this.commissions);
}

class CommissionsError extends CommissionsState {
  final String message;
  
  CommissionsError(this.message);
}