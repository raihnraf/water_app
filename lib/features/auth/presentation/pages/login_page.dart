import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_sizes.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/constants/app_text_styles.dart';
import 'package:water_app/core/widgets/app_card.dart';
import 'package:water_app/core/widgets/decorative_blob.dart';
import 'package:water_app/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:water_app/routing/app_routes.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _LoginView();
  }
}

class _LoginView extends StatelessWidget {
  const _LoginView();

  void _onLogin(BuildContext context) {
    HapticFeedback.mediumImpact();
    context.read<AuthCubit>().login(phone: '+62 812-9876-5432');
  }

  void _onWhatsAppLogin(BuildContext context) {
    HapticFeedback.mediumImpact();
    context.read<AuthCubit>().loginWithWhatsApp(phone: '+62 812-9876-5432');
  }

  void _onGoogleLogin(BuildContext context) {
    HapticFeedback.mediumImpact();
    context.read<AuthCubit>().loginWithGoogle();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state.status == AuthStatus.authenticated && context.mounted) {
          context.go(AppRoutes.dashboard);
        }
      },
      child: Scaffold(
        body: Stack(
          fit: StackFit.expand,
          children: [
            // Background gradient blobs
            const DecorativeBlob(
              color: AppColors.secondaryContainer20,
              size: 384,
              top: -160,
              right: -160,
            ),
            const DecorativeBlob(
              color: AppColors.primaryContainer10,
              size: 384,
              bottom: -160,
              left: -160,
            ),
            // Top gradient
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 384,
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.surfaceContainer,
                      AppColors.surface,
                    ],
                  ),
                ),
              ),
            ),
            // Content
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: MediaQuery.of(context).size.height -
                        MediaQuery.of(context).padding.top -
                        MediaQuery.of(context).padding.bottom,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 48),
                      // Logo
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: AppColors.primaryContainer,
                          borderRadius: BorderRadius.circular(AppSizes.radiusLg),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.primaryContainer15,
                              blurRadius: 30,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.water_drop,
                          color: AppColors.onPrimary,
                          size: 40,
                        ),
                      ),
                      const SizedBox(height: 16),
                      // Title
                      Text(
                        AppStrings.appName,
                        style: AppTextStyles.h1.copyWith(
                          color: AppColors.primary,
                          letterSpacing: -0.5,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        AppStrings.appTagline,
                        style: AppTextStyles.bodyLg.copyWith(
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 48),
                      // Card
                      AppCard(
                        child: Column(
                          children: [
                            // Phone button
                            SizedBox(
                              width: double.infinity,
                              child: BlocBuilder<AuthCubit, AuthState>(
                                builder: (context, state) {
                                  final isLoading = state.status == AuthStatus.loading;
                                  return ElevatedButton.icon(
                                    key: const ValueKey('phoneLoginButton'),
                                    onPressed: isLoading ? null : () => _onLogin(context),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColors.primaryContainer,
                                      foregroundColor: AppColors.onPrimary,
                                      padding: const EdgeInsets.symmetric(vertical: 14),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(AppSizes.radiusMd),
                                      ),
                                      elevation: 0,
                                    ),
                                    icon: isLoading
                                        ? const SizedBox(
                                            width: 20,
                                            height: 20,
                                            child: CircularProgressIndicator(
                                              strokeWidth: 2,
                                              color: Colors.white,
                                            ),
                                          )
                                        : const Icon(Icons.phone_iphone, size: 20),
                                    label: Text(
                                      isLoading ? AppStrings.processing : AppStrings.continueWithPhone,
                                      style: AppTextStyles.button,
                                    ),
                                  );
                                },
                              ),
                            ),
                            const SizedBox(height: 16),
                            // Divider
                            Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    color: AppColors.outlineVariant40,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16),
                                  child: Text(
                                    AppStrings.or,
                                    style: AppTextStyles.bodySm,
                                  ),
                                ),
                                Expanded(
                                  child: Divider(
                                    color: AppColors.outlineVariant40,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // WhatsApp button
                            BlocBuilder<AuthCubit, AuthState>(
                              builder: (context, state) {
                                final isLoading = state.status == AuthStatus.loading;
                                return _SocialButton(
                                  key: const ValueKey('whatsappLoginButton'),
                                  icon: Image.asset(
                                    'assets/images/whatsapp_logo.png',
                                    width: 24,
                                    height: 24,
                                  ),
                                  label: AppStrings.continueWithWhatsApp,
                                  onPressed: isLoading ? () {} : () => _onWhatsAppLogin(context),
                                );
                              },
                            ),
                            const SizedBox(height: 12),
                            // Google button
                            BlocBuilder<AuthCubit, AuthState>(
                              builder: (context, state) {
                                final isLoading = state.status == AuthStatus.loading;
                                return _SocialButton(
                                  key: const ValueKey('googleLoginButton'),
                                  icon: Image.asset(
                                    'assets/images/google_g.png',
                                    width: 24,
                                    height: 24,
                                  ),
                                  label: AppStrings.continueWithGoogle,
                                  onPressed: isLoading ? () {} : () => _onGoogleLogin(context),
                                );
                              },
                            ),
                            const SizedBox(height: 24),
                            // Sign up
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  AppStrings.newHere,
                                  style: AppTextStyles.bodyMd.copyWith(
                                    color: AppColors.onSurfaceVariant,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                GestureDetector(
                                  onTap: () => _onLogin(context),
                                  child: Text(
                                    AppStrings.signUp,
                                    style: AppTextStyles.bodyMd.copyWith(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32),
                      // Terms
                      Text(
                        AppStrings.termsText,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodySm.copyWith(
                          color: AppColors.outline,
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final Widget icon;
  final String label;
  final VoidCallback onPressed;

  const _SocialButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.onSurface,
          backgroundColor: AppColors.surfaceContainerLowest,
          side: BorderSide(
            color: AppColors.outlineVariant50,
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppSizes.radiusMd),
          ),
        ),
        icon: icon,
        label: Text(
          label,
          style: AppTextStyles.bodyMd.copyWith(
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
