class RegisterRequest {
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String password;
  final String passwordConfirmation;
  final String? promoCode;  // ✅ NOUVEAU

  RegisterRequest({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.password,
    required this.passwordConfirmation,
    this.promoCode, // ✅ NOUVEAU
  });
  
  Map<String, dynamic> toJson() {
    return {
      'first_name': firstName,
      'last_name': lastName,
      'email': email,
      'phone': phone,
      'password': password,
      'password_confirmation': passwordConfirmation,
      if (promoCode != null && promoCode!.isNotEmpty) 'promo_code': promoCode,  // ✅ AJOUTE CETTE LIGNE
    };
  }
}