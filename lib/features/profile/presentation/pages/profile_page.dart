import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/constants/app_text_styles.dart';
import 'package:water_app/core/widgets/app_sliver_app_bar.dart';
import 'package:water_app/core/widgets/error_retry_view.dart';
import 'package:water_app/core/widgets/loading_indicator.dart';
import 'package:water_app/features/auth/domain/entities/user.dart';
import 'package:water_app/features/profile/domain/entities/customer_profile.dart';
import 'package:water_app/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:water_app/features/auth/presentation/bloc/auth_cubit.dart';
import 'package:water_app/features/profile/presentation/widgets/settings_card.dart';
import 'package:water_app/features/profile/presentation/widgets/water_wave_banner.dart';
import 'package:water_app/injection_container.dart';
import 'package:water_app/routing/app_routes.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ProfileCubit>()..loadProfile(),
      child: const _ProfileView(),
    );
  }
}

class _ProfileView extends StatelessWidget {
  const _ProfileView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, profileState) {
          if (profileState.status == ProfileStatus.loading) {
            return const Center(child: LoadingIndicator());
          }
          if (profileState.status == ProfileStatus.error) {
            return ErrorRetryView(
              message: profileState.errorMessage ?? AppStrings.errorGeneric,
              onRetry: () => context.read<ProfileCubit>().loadProfile(),
            );
          }

          final customerProfile = profileState.profile;
          if (customerProfile == null) return const SizedBox.shrink();

          return BlocBuilder<AuthCubit, AuthState>(
            builder: (context, authState) {
              final user = authState.user;
              if (user == null) return const SizedBox.shrink();

              return CustomScrollView(
                slivers: [
                  const AppSliverAppBar(showAvatar: false),
                  SliverPadding(
                    padding: const EdgeInsets.all(16),
                    sliver: SliverList(
                      delegate: SliverChildListDelegate([
                        // Profile Header
                        _ProfileHeader(
                          user: user,
                          customerProfile: customerProfile,
                        ),
                        const SizedBox(height: 24),
                        // Settings Grid
                        const _SettingsGrid(),
                        const SizedBox(height: 16),
                        // Logout Button
                        const _LogoutButton(),
                        const SizedBox(height: 100),
                      ]),
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final User user;
  final CustomerProfile customerProfile;

  const _ProfileHeader({
    required this.user,
    required this.customerProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.outlineVariant.withOpacity(0.3),
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryContainer.withOpacity(0.08),
            blurRadius: 20,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Water Wave Banner
          WaterWaveBanner(
            customerNumber: customerProfile.customerNumber,
            address: customerProfile.address,
            lastBillAmount: customerProfile.lastBillAmount,
            lastBillDate: customerProfile.lastBillDate,
          ),
          // Avatar (overlaps banner)
          Transform.translate(
            offset: const Offset(0, -36),
            child: Stack(
              children: [
                CircleAvatar(
                  radius: 48,
                  backgroundColor: AppColors.surfaceContainerLowest,
                  child: CircleAvatar(
                    radius: 44,
                    backgroundColor: AppColors.primaryContainer,
                    child: Text(
                      user.name.substring(0, 1),
                      style: AppTextStyles.h1.copyWith(
                        color: AppColors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 2,
                  right: 2,
                  child: Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.surfaceContainerLowest,
                        width: 2,
                      ),
                    ),
                    child: const Icon(
                      Icons.edit,
                      color: AppColors.onPrimary,
                      size: 16,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
            child: Column(
              children: [
                // Name
                Text(
                  user.name,
                  style: AppTextStyles.h1.copyWith(fontSize: 24),
                ),
                const SizedBox(height: 4),
                // Email & Phone
                Text(
                  '${user.email} • ${user.phone}',
                  style: AppTextStyles.bodyMd.copyWith(
                    color: AppColors.onSurfaceVariant,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                // Verified Badge
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceContainer,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: AppColors.outlineVariant.withOpacity(0.3),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.verified,
                        size: 16,
                        color: AppColors.secondary,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        AppStrings.verifiedAccount,
                        style: AppTextStyles.labelCaps.copyWith(
                          color: AppColors.onSurface,
                        ),
                      ),
                    ],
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

class _SettingsGrid extends StatelessWidget {
  const _SettingsGrid();

  @override
  Widget build(BuildContext context) {
    final items = [
      SettingsItem(
        icon: Icons.manage_accounts,
        iconColor: AppColors.onPrimaryFixed,
        bgColor: AppColors.primaryFixed,
        title: AppStrings.accountSettings,
        subtitle: AppStrings.accountSettingsDesc,
      ),
      SettingsItem(
        icon: Icons.electric_meter,
        iconColor: AppColors.onSecondaryContainer,
        bgColor: AppColors.secondaryContainer,
        title: AppStrings.linkedMeters,
        subtitle: AppStrings.linkedMetersDesc,
      ),
      SettingsItem(
        icon: Icons.notifications_active,
        iconColor: AppColors.onPrimaryFixed,
        bgColor: AppColors.primaryFixed,
        title: AppStrings.notificationPreferences,
        subtitle: AppStrings.notificationPreferencesDesc,
      ),
      SettingsItem(
        icon: Icons.credit_card,
        iconColor: AppColors.onSecondaryContainer,
        bgColor: AppColors.secondaryContainer,
        title: AppStrings.paymentMethods,
        subtitle: AppStrings.paymentMethodsDesc,
      ),
    ];

    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.3,
      children: items.map((item) => SettingsCard(item: item)).toList(),
    );
  }
}

class _LogoutButton extends StatelessWidget {
  const _LogoutButton();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () {
          context.read<AuthCubit>().logout();
          context.go(AppRoutes.login);
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.error,
          foregroundColor: AppColors.onError,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
        icon: const Icon(Icons.logout, size: 20),
        label: Text(
          AppStrings.logout,
          style: AppTextStyles.button.copyWith(color: AppColors.onError),
        ),
      ),
    );
  }
}
