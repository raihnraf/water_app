import 'package:flutter/material.dart';
import 'package:hello_vibe/core/constants/app_colors.dart';

class CameraOverlay extends StatefulWidget {
  const CameraOverlay({super.key});

  @override
  State<CameraOverlay> createState() => _CameraOverlayState();
}

class _CameraOverlayState extends State<CameraOverlay>
    with SingleTickerProviderStateMixin {
  late AnimationController _scanController;

  @override
  void initState() {
    super.initState();
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _scanController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final frameWidth = constraints.maxWidth * 0.85;
        final frameHeight = frameWidth * 0.5;

        return Stack(
          fit: StackFit.expand,
          children: [
            // Dark overlay with cutout
            CustomPaint(
              size: Size(constraints.maxWidth, constraints.maxHeight),
              painter: _ScannerOverlayPainter(
                frameWidth: frameWidth,
                frameHeight: frameHeight,
              ),
            ),
            // Center frame with corner brackets
            Center(
              child: SizedBox(
                width: frameWidth,
                height: frameHeight,
                child: Stack(
                  children: [
                    // Corner brackets
                    Positioned(
                      top: 0,
                      left: 0,
                      child: _cornerBracket(
                        borderTop: true,
                        borderLeft: true,
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: _cornerBracket(
                        borderTop: true,
                        borderRight: true,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      child: _cornerBracket(
                        borderBottom: true,
                        borderLeft: true,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      right: 0,
                      child: _cornerBracket(
                        borderBottom: true,
                        borderRight: true,
                      ),
                    ),
                    // Scanning line
                    AnimatedBuilder(
                      animation: _scanController,
                      builder: (context, child) {
                        return Positioned(
                          top: _scanController.value * (frameHeight - 2),
                          left: 8,
                          right: 8,
                          child: Container(
                            height: 2,
                            decoration: BoxDecoration(
                              color: AppColors.secondaryFixed.withOpacity(0.8),
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.secondaryFixed.withOpacity(0.6),
                                  blurRadius: 8,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _cornerBracket({
    bool borderTop = false,
    bool borderBottom = false,
    bool borderLeft = false,
    bool borderRight = false,
  }) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        border: Border(
          top: borderTop
              ? const BorderSide(
                  color: AppColors.secondaryFixed,
                  width: 3,
                )
              : BorderSide.none,
          bottom: borderBottom
              ? const BorderSide(
                  color: AppColors.secondaryFixed,
                  width: 3,
                )
              : BorderSide.none,
          left: borderLeft
              ? const BorderSide(
                  color: AppColors.secondaryFixed,
                  width: 3,
                )
              : BorderSide.none,
          right: borderRight
              ? const BorderSide(
                  color: AppColors.secondaryFixed,
                  width: 3,
                )
              : BorderSide.none,
        ),
        borderRadius: BorderRadius.only(
          topLeft: borderTop && borderLeft ? const Radius.circular(12) : Radius.zero,
          topRight: borderTop && borderRight ? const Radius.circular(12) : Radius.zero,
          bottomLeft: borderBottom && borderLeft ? const Radius.circular(12) : Radius.zero,
          bottomRight: borderBottom && borderRight ? const Radius.circular(12) : Radius.zero,
        ),
      ),
    );
  }
}

class _ScannerOverlayPainter extends CustomPainter {
  final double frameWidth;
  final double frameHeight;

  _ScannerOverlayPainter({
    required this.frameWidth,
    required this.frameHeight,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.primary.withOpacity(0.75)
      ..style = PaintingStyle.fill;

    final frameLeft = (size.width - frameWidth) / 2;
    final frameTop = (size.height - frameHeight) / 2;

    final fullRect = Rect.fromLTWH(0, 0, size.width, size.height);
    final frameRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(frameLeft, frameTop, frameWidth, frameHeight),
      const Radius.circular(12),
    );

    final fullPath = Path()..addRect(fullRect);
    final framePath = Path()..addRRect(frameRect);

    final resultPath = Path.combine(
      PathOperation.difference,
      fullPath,
      framePath,
    );

    canvas.drawPath(resultPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
