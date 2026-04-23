import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hello_vibe/core/constants/app_colors.dart';
import 'package:hello_vibe/core/constants/app_strings.dart';
import 'package:hello_vibe/core/constants/app_text_styles.dart';
import 'package:hello_vibe/core/widgets/loading_indicator.dart';
import 'package:hello_vibe/features/profile/domain/entities/user_profile.dart';
import 'package:hello_vibe/features/profile/presentation/bloc/profile_cubit.dart';
import 'package:hello_vibe/features/profile/presentation/widgets/water_wave_banner.dart';
import 'package:hello_vibe/routing/app_routes.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileCubit()..loadProfile(),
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
        builder: (context, state) {
          if (state.status == ProfileStatus.loading) {
            return const Center(child: LoadingIndicator());
          }
          if (state.status == ProfileStatus.error) {
            return Center(
              child: Text(
                state.errorMessage ?? AppStrings.errorGeneric,
                style: AppTextStyles.bodyMd,
              ),
            );
          }

          final profile = state.profile;
          if (profile == null) return const SizedBox.shrink();

          return CustomScrollView(
            slivers: [
              // AppBar
              SliverAppBar(
                pinned: true,
                floating: true,
                backgroundColor: AppColors.surface.withOpacity(0.9),
                surfaceTintColor: Colors.transparent,
                title: Text(
                  AppStrings.appName,
                  style: AppTextStyles.h3.copyWith(color: AppColors.primary),
                ),
                centerTitle: true,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.notifications_outlined),
                    onPressed: () {},
                  ),
                ],
              ),
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Profile Header
                    _ProfileHeader(profile: profile),
                    const SizedBox(height: 24),
                    // Settings Grid
                    _SettingsGrid(),
                    const SizedBox(height: 16),
                    // Logout Button
                    _LogoutButton(),
                    const SizedBox(height: 100),
                  ]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ProfileHeader extends StatelessWidget {
  final UserProfile profile;

  const _ProfileHeader({required this.profile});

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
            customerNumber: profile.customerNumber,
            address: profile.address,
            lastBillAmount: profile.lastBillAmount,
            lastBillPeriod: profile.lastBillPeriod,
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
                      profile.name.substring(0, 1),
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
                  profile.name,
                  style: AppTextStyles.h1.copyWith(fontSize: 24),
                ),
                const SizedBox(height: 4),
                // Email & Phone
                Text(
                  '${profile.email} • ${profile.phone}',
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
  @override
  Widget build(BuildContext context) {
    final items = [
      _SettingsItem(
        icon: Icons.manage_accounts,
        iconColor: AppColors.onPrimaryFixed,
        bgColor: AppColors.primaryFixed,
        title: AppStrings.accountSettings,
        subtitle: AppStrings.accountSettingsDesc,
      ),
      _SettingsItem(
        icon: Icons.electric_meter,
        iconColor: AppColors.onSecondaryContainer,
        bgColor: AppColors.secondaryContainer,
        title: AppStrings.linkedMeters,
        subtitle: AppStrings.linkedMetersDesc,
      ),
      _SettingsItem(
        icon: Icons.notifications_active,
        iconColor: AppColors.onPrimaryFixed,
        bgColor: AppColors.primaryFixed,
        title: AppStrings.notificationPreferences,
        subtitle: AppStrings.notificationPreferencesDesc,
      ),
      _SettingsItem(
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
      children: items.map((item) => _SettingsCard(item: item)).toList(),
    );
  }
}

class _SettingsItem {
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final String title;
  final String subtitle;

  _SettingsItem({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.title,
    required this.subtitle,
  });
}

class _SettingsCard extends StatelessWidget {
  final _SettingsItem item;

  const _SettingsCard({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: item.bgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(item.icon, color: item.iconColor, size: 20),
          ),
          const Spacer(),
          Text(
            item.title,
            style: AppTextStyles.h3.copyWith(fontSize: 14),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            item.subtitle,
            style: AppTextStyles.bodySm.copyWith(fontSize: 11),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _LogoutButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: () => context.go(AppRoutes.login),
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
