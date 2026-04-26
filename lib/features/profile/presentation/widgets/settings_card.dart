import 'package:flutter/material.dart';
import 'package:water_app/core/constants/app_sizes.dart';
import 'package:water_app/core/constants/app_text_styles.dart';
import 'package:water_app/core/widgets/app_card.dart';

class SettingsItem {
  final IconData icon;
  final Color iconColor;
  final Color bgColor;
  final String title;
  final String subtitle;

  const SettingsItem({
    required this.icon,
    required this.iconColor,
    required this.bgColor,
    required this.title,
    required this.subtitle,
  });
}

class SettingsCard extends StatelessWidget {
  final SettingsItem item;

  const SettingsCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: AppSizes.settingsIconContainer,
            height: AppSizes.settingsIconContainer,
            decoration: BoxDecoration(
              color: item.bgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(item.icon, color: item.iconColor, size: AppSizes.iconMd),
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
