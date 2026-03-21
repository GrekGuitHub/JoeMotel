import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/router/app_router.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../../shared/widgets/custom_text_field.dart';
import '../../../../core/utils/validators.dart';
import '../providers/auth_provider.dart';
import '../providers/auth_state.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _promoCodeController = TextEditingController(); // ✅ NOUVEAU

  bool _isPromoCodeValid = false; // ✅ NOUVEAU
  bool _isValidatingPromoCode = false; // ✅ NOUVEAU

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _promoCodeController.dispose(); // ✅ NOUVEAU
    super.dispose();
  }

  void _handleRegister() {
    if (_formKey.currentState!.validate()) {
      ref.read(authProvider.notifier).register(
            firstName: _firstNameController.text.trim(),
            lastName: _lastNameController.text.trim(),
            email: _emailController.text.trim(),
            phone: _phoneController.text.trim(),
            password: _passwordController.text,
            passwordConfirmation: _confirmPasswordController.text,
            promoCode: _promoCodeController.text.trim().isNotEmpty
                ? _promoCodeController.text.trim()
                : null, // ✅ NOUVEAU
          );
    }
  }

  // ✅ NOUVEAU - Valider le code promo
  Future<void> _validatePromoCode(String code) async {
    if (code.isEmpty) {
      setState(() {
        _isPromoCodeValid = false;
        _isValidatingPromoCode = false;
      });
      return;
    }

    setState(() {
      _isValidatingPromoCode = true;
    });

    // TODO: Appeler l'API pour valider le code
    // Pour l'instant, simuler une validation
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isPromoCodeValid = code.length >= 8; // Simulation
      _isValidatingPromoCode = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final isLoading = authState is AuthLoading;

    ref.listen<AuthState>(authProvider, (previous, next) {
      if (next is AuthError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.message),
            backgroundColor: AppColors.error,
          ),
        );
      }

      if (next is AuthAuthenticated) {
        Navigator.pushReplacementNamed(context, AppRouter.home);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Bienvenue ${next.user.fullName} !'),
            backgroundColor: AppColors.success,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 20),

                // Logo
                Center(
                  child: Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppColors.primary,
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.hotel,
                      size: 50,
                      color: AppColors.primary,
                    ),
                  ),
                ),

                const SizedBox(height: 32),

                // Title
                Text(
                  'Créer un compte',
                  style: Theme.of(context).textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),

                const SizedBox(height: 8),

                Text(
                  'Rejoignez Joe & Joe Motel',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),

                const SizedBox(height: 32),

                // First Name
                CustomTextField(
                  label: 'Prénom',
                  hint: 'Entrez votre prénom',
                  controller: _firstNameController,
                  prefixIcon: const Icon(Icons.person_outline),
                  validator: Validators.validateRequired,
                  enabled: !isLoading,
                ),

                const SizedBox(height: 16),

                // Last Name
                CustomTextField(
                  label: 'Nom',
                  hint: 'Entrez votre nom',
                  controller: _lastNameController,
                  prefixIcon: const Icon(Icons.person_outline),
                  validator: Validators.validateRequired,
                  enabled: !isLoading,
                ),

                const SizedBox(height: 16),

                // Email
                CustomTextField(
                  label: 'Email',
                  hint: 'exemple@email.com',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: const Icon(Icons.email_outlined),
                  validator: Validators.validateEmail,
                  enabled: !isLoading,
                ),

                const SizedBox(height: 16),

                // Phone
                CustomTextField(
                  label: 'Téléphone',
                  hint: '+237 6XX XX XX XX',
                  controller: _phoneController,
                  keyboardType: TextInputType.phone,
                  prefixIcon: const Icon(Icons.phone_outlined),
                  validator: Validators.validatePhone,
                  enabled: !isLoading,
                ),

                const SizedBox(height: 16),

                // Password
                CustomTextField(
                  label: 'Mot de passe',
                  hint: 'Au moins 6 caractères',
                  controller: _passwordController,
                  obscureText: true,
                  prefixIcon: const Icon(Icons.lock_outline),
                  validator: Validators.validatePassword,
                  enabled: !isLoading,
                ),

                const SizedBox(height: 16),

                // Confirm Password
                CustomTextField(
                  label: 'Confirmer le mot de passe',
                  hint: 'Répétez votre mot de passe',
                  controller: _confirmPasswordController,
                  obscureText: true,
                  prefixIcon: const Icon(Icons.lock_outline),
                  validator: (value) {
                    if (value != _passwordController.text) {
                      return 'Les mots de passe ne correspondent pas';
                    }
                    return null;
                  },
                  enabled: !isLoading,
                ),

                const SizedBox(height: 24),

                // ✅ NOUVEAU - Section Code Promo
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(
                            Icons.local_offer,
                            color: AppColors.primary,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Code Promo (optionnel)',
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Entrez le code promo d\'un promoteur pour bénéficier d\'avantages',
                        style: TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 12),
                      CustomTextField(
                        hint: 'Ex: TAXI2024AB',
                        controller: _promoCodeController,
                        prefixIcon: const Icon(Icons.qr_code),
                        enabled: !isLoading,
                        suffixIcon: _isValidatingPromoCode
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: Padding(
                                  padding: EdgeInsets.all(12),
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: AppColors.primary,
                                  ),
                                ),
                              )
                            : _promoCodeController.text.isNotEmpty
                                ? Icon(
                                    _isPromoCodeValid
                                        ? Icons.check_circle
                                        : Icons.cancel,
                                    color: _isPromoCodeValid
                                        ? AppColors.success
                                        : AppColors.error,
                                  )
                                : null,
                        onChanged: (value) {
                          if (value.length >= 8) {
                            _validatePromoCode(value);
                          }
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 32),

                // Register Button
                CustomButton(
                  text: 'S\'inscrire',
                  onPressed: isLoading ? null : _handleRegister,
                  isLoading: isLoading,
                ),

                const SizedBox(height: 24),

                // Login Link
                Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'Déjà un compte ? ',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      TextButton(
                        onPressed: isLoading
                            ? null
                            : () {
                                Navigator.pushReplacementNamed(
                                    context, AppRouter.login);
                              },
                        style: TextButton.styleFrom(
                          padding: EdgeInsets.zero,
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: Text(
                          'Connectez-vous',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}