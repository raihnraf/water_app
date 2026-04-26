import 'package:flutter/material.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/constants/app_text_styles.dart';

class MainAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MainAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: AppColors.surface90,
      surfaceTintColor: Colors.transparent,
      elevation: 0,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          color: AppColors.surface90,
          border: Border(
            bottom: BorderSide(
              color: AppColors.outlineVariant30,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primaryContainer05,
              blurRadius: 20,
              offset: const Offset(0, 4),
            ),
          ],
        ),
      ),
      title: Text(
        AppStrings.appName,
        style: AppTextStyles.h3.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w800,
        ),
      ),
      centerTitle: true,
      leading: Padding(
        padding: const EdgeInsets.all(8),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColors.outlineVariant30,
            ),
          ),
          child: ClipOval(
            child: const Icon(
              Icons.person,
              color: AppColors.outline,
            ),
          ),
        ),
      ),
      leadingWidth: 56,
      actions: [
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

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
