import 'package:flutter/material.dart';
import 'package:water_app/core/constants/app_assets.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/constants/app_text_styles.dart';

class AppSliverAppBar extends StatelessWidget {
  final Widget? title;
  final List<Widget>? actions;
  final bool showAvatar;

  const AppSliverAppBar({
    super.key,
    this.title,
    this.actions,
    this.showAvatar = true,
  });

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      floating: true,
      backgroundColor: AppColors.surface.withOpacity(0.9),
      surfaceTintColor: Colors.transparent,
      title: title ??
          Text(
            AppStrings.appName,
            style: AppTextStyles.h3.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
            ),
          ),
      centerTitle: true,
      leading: showAvatar
          ? Padding(
              padding: const EdgeInsets.all(8),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.outlineVariant.withOpacity(0.3),
                  ),
                ),
                child: ClipOval(
                  child: Image.network(
                    AppAssets.defaultAvatarUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.person,
                      color: AppColors.outline,
                    ),
                  ),
                ),
              ),
            )
          : null,
      leadingWidth: showAvatar ? 56 : null,
      actions: actions ??
          [
            IconButton(
              icon: const Icon(
                Icons.notifications_outlined,
                color: AppColors.primary,
              ),
              onPressed: () {},
            ),
          ],
    );
  }
}
