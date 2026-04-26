import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/constants/app_text_styles.dart';
import 'package:water_app/core/utils/helpers.dart';

class WaterWaveBanner extends StatelessWidget {
  final String customerNumber;
  final String address;
  final double? lastBillAmount;
  final DateTime? lastBillDate;

  const WaterWaveBanner({
    super.key,
    required this.customerNumber,
    required this.address,
    this.lastBillAmount,
    this.lastBillDate,
  });

  String get _formattedBillAmount {
    if (lastBillAmount == null) return '';
    return Helpers.formatCurrency(lastBillAmount!);
  }

  String get _formattedBillPeriod {
    if (lastBillDate == null) return '';
    return DateFormat('MMM yyyy', 'id_ID').format(lastBillDate!);
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
      child: Container(
        height: 160,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.primaryContainer,
              AppColors.primary,
              Color(0xFF0088DD),
            ],
          ),
        ),
        child: Stack(
          children: [
            // Wave decorations
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: CustomPaint(
                painter: _WavePainter(),
                child: const SizedBox(height: 60),
              ),
            ),
            // Water drop icons (decorative)
            const Positioned(
              top: 12,
              right: 20,
              child: Opacity(
                opacity: 0.15,
                child: Icon(Icons.water_drop, size: 80, color: Colors.white),
              ),
            ),
            const Positioned(
              top: 40,
              right: 80,
              child: Opacity(
                opacity: 0.1,
                child: Icon(Icons.water_drop, size: 40, color: Colors.white),
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.water_drop,
                          size: 18, color: AppColors.secondaryFixed),
                      const SizedBox(width: 6),
                      Text(
                        AppStrings.appName,
                        style: AppTextStyles.h3.copyWith(
                          color: AppColors.onPrimary,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${AppStrings.customerNumber}: $customerNumber',
                          style: AppTextStyles.labelCaps.copyWith(
                            color: Colors.white,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 14, color: Colors.white70),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          address,
                          style: AppTextStyles.bodySm.copyWith(
                            color: Colors.white.withOpacity(0.85),
                            fontSize: 12,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const Spacer(),
                  if (lastBillAmount != null && lastBillDate != null)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              AppStrings.lastBill,
                              style: AppTextStyles.labelCaps.copyWith(
                                color: Colors.white.withOpacity(0.7),
                                fontSize: 10,
                              ),
                            ),
                            Text(
                              _formattedBillAmount,
                              style: AppTextStyles.h3.copyWith(
                                color: AppColors.onPrimary,
                                fontSize: 18,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.secondaryFixed.withOpacity(0.25),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: AppColors.secondaryFixed.withOpacity(0.4),
                            ),
                          ),
                          child: Text(
                            _formattedBillPeriod,
                            style: AppTextStyles.labelCaps.copyWith(
                              color: AppColors.secondaryFixed,
                              fontSize: 11,
                            ),
                          ),
                        ),
                      ],
                    ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WavePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;

    // Wave 1 (back)
    paint.color = Colors.white.withOpacity(0.08);
    final path1 = Path();
    path1.moveTo(0, size.height * 0.5);
    path1.quadraticBezierTo(
      size.width * 0.25,
      0,
      size.width * 0.5,
      size.height * 0.4,
    );
    path1.quadraticBezierTo(
      size.width * 0.75,
      size.height * 0.8,
      size.width,
      size.height * 0.3,
    );
    path1.lineTo(size.width, size.height);
    path1.lineTo(0, size.height);
    path1.close();
    canvas.drawPath(path1, paint);

    // Wave 2 (front)
    paint.color = Colors.white.withOpacity(0.12);
    final path2 = Path();
    path2.moveTo(0, size.height * 0.6);
    path2.quadraticBezierTo(
      size.width * 0.3,
      size.height * 0.2,
      size.width * 0.5,
      size.height * 0.5,
    );
    path2.quadraticBezierTo(
      size.width * 0.7,
      size.height * 0.8,
      size.width,
      size.height * 0.4,
    );
    path2.lineTo(size.width, size.height);
    path2.lineTo(0, size.height);
    path2.close();
    canvas.drawPath(path2, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
