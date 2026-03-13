class User {
  final int id;
  final String firstName;
  final String lastName;
  final String fullName;
  final String email;
  final String phone;
  final String role;
  final bool? isActive;
  final DateTime? emailVerifiedAt;
  final DateTime createdAt;
  
  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.role,
    this.isActive,
    this.emailVerifiedAt,
    required this.createdAt,
  });
  
  // Helper methods
  bool get isClient => role == 'client';
  bool get isAdmin => role == 'admin';
  bool get isPromoter => role == 'promoter';  // ✅ Getter basé sur role
  bool get isUserActive => isActive ?? true;
}