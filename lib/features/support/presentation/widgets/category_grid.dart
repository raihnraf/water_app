import 'package:flutter/material.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_sizes.dart';
import 'package:water_app/core/constants/app_text_styles.dart';
import 'package:water_app/features/support/domain/entities/support_category.dart';

class CategoryGrid extends StatefulWidget {
  final List<SupportCategory> categories;

  const CategoryGrid({super.key, required this.categories});

  @override
  State<CategoryGrid> createState() => _CategoryGridState();
}

class _CategoryGridState extends State<CategoryGrid>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.2,
      children: widget.categories.asMap().entries.map((entry) {
        final index = entry.key;
        final category = entry.value;
        final delay = index * 0.1;
        return TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 400),
          curve: Interval(delay, 1.0, curve: Curves.easeOutCubic),
          builder: (context, value, child) {
            return Transform.translate(
              offset: Offset(0, 20 * (1 - value)),
              child: Opacity(
                opacity: value,
                child: _CategoryCard(category: category),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}

class _CategoryCard extends StatefulWidget {
  final SupportCategory category;

  const _CategoryCard({required this.category});

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressController;
  bool _isPressed = false;

  @override
  void initState() {
    super.initState();
    _pressController = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  IconData _getIcon(String categoryId) {
    switch (categoryId) {
      case 'billing':
        return Icons.receipt_long;
      case 'technical':
        return Icons.build;
      case 'account':
        return Icons.person;
      case 'faq':
        return Icons.help_center;
      default:
        return Icons.category;
    }
  }

  List<Color> _getGradientColors(String categoryId) {
    switch (categoryId) {
      case 'billing':
        return const [AppColors.categoryBillingStart, AppColors.categoryBillingEnd];
      case 'technical':
        return const [AppColors.categoryTechnicalStart, AppColors.categoryTechnicalEnd];
      case 'account':
        return const [AppColors.categoryAccountStart, AppColors.categoryAccountEnd];
      case 'faq':
        return const [AppColors.categoryFaqStart, AppColors.categoryFaqEnd];
      default:
        return [AppColors.primary, AppColors.primaryContainer];
    }
  }

  @override
  Widget build(BuildContext context) {
    final gradientColors = _getGradientColors(widget.category.id);

    return GestureDetector(
      onTapDown: (_) {
        setState(() => _isPressed = true);
        _pressController.forward();
      },
      onTapUp: (_) {
        setState(() => _isPressed = false);
        _pressController.reverse();
      },
      onTapCancel: () {
        setState(() => _isPressed = false);
        _pressController.reverse();
      },
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Membuka kategori "${widget.category.label}"'),
            duration: const Duration(seconds: 1),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppSizes.radiusMd),
            ),
          ),
        );
      },
      child: AnimatedBuilder(
        animation: _pressController,
        builder: (context, child) {
          return Transform.scale(
            scale: 1.0 - (_pressController.value * 0.04),
            child: child,
          );
        },
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: gradientColors,
            ),
            borderRadius: BorderRadius.circular(AppSizes.radiusLg),
            boxShadow: [
              BoxShadow(
                color: gradientColors[0].withOpacity(0.3),
                blurRadius: 16,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSizes.spacingLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Icon + arrow row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: AppColors.white20,
                        shape: BoxShape.circle,
                        boxShadow: _isPressed
                            ? [
                                BoxShadow(
                                  color: AppColors.white20,
                                  blurRadius: 12,
                                  spreadRadius: 2,
                                ),
                              ]
                            : null,
                      ),
                      child: Icon(
                        _getIcon(widget.category.id),
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    Container(
                      width: 28,
                      height: 28,
                      decoration: BoxDecoration(
                        color: AppColors.white15,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 12,
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                // Label
                Text(
                  widget.category.label,
                  style: AppTextStyles.h3.copyWith(
                    color: Colors.white,
                    fontSize: 15,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                // Description
                Text(
                  widget.category.description,
                  style: AppTextStyles.bodySm.copyWith(
                    color: AppColors.onSecondary75,
                    fontSize: 11,
                    height: 1.3,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
