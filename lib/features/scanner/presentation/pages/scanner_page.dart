import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hello_vibe/core/constants/app_colors.dart';
import 'package:hello_vibe/core/constants/app_strings.dart';
import 'package:hello_vibe/core/constants/app_text_styles.dart';
import 'package:hello_vibe/features/scanner/presentation/bloc/scanner_cubit.dart';
import 'package:hello_vibe/features/scanner/presentation/bloc/scanner_state.dart';
import 'package:hello_vibe/features/scanner/presentation/widgets/camera_overlay.dart';
import 'package:hello_vibe/features/scanner/presentation/widgets/flash_effect.dart';
import 'package:hello_vibe/injection_container.dart';

class ScannerPage extends StatelessWidget {
  const ScannerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ScannerCubit>(),
      child: const _ScannerView(),
    );
  }
}

class _ScannerView extends StatefulWidget {
  const _ScannerView();

  @override
  State<_ScannerView> createState() => _ScannerViewState();
}

class _ScannerViewState extends State<_ScannerView> {
  bool _showFlash = false;
  bool _flashOn = false;

  void _triggerFlash() {
    setState(() => _showFlash = true);
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) setState(() => _showFlash = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Camera Background Feed Simulation
          Image.network(
            'https://images.unsplash.com/photo-1584622650111-993a426fbf0a?auto=format&fit=crop&w=800&q=80',
            fit: BoxFit.cover,
            opacity: const AlwaysStoppedAnimation(0.9),
            errorBuilder: (context, error, stackTrace) => Container(
              color: AppColors.tertiary,
            ),
          ),
          // Subtle blur
          Container(
            color: Colors.black.withOpacity(0.1),
          ),
          // Scanner Overlay
          const CameraOverlay(),
          // Flash Effect
          FlashEffect(visible: _showFlash),
          // UI Layer
          SafeArea(
            child: Column(
              children: [
                // Top Controls
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Close Button
                      _CircleButton(
                        icon: Icons.close,
                        onPressed: () => context.pop(),
                      ),
                      // Right Controls
                      Column(
                        children: [
                          _CircleButton(
                            icon: _flashOn ? Icons.flash_on : Icons.flash_off,
                            iconColor: _flashOn
                                ? AppColors.secondaryFixed
                                : Colors.white,
                            onPressed: () {
                              setState(() => _flashOn = !_flashOn);
                              HapticFeedback.lightImpact();
                            },
                          ),
                          const SizedBox(height: 12),
                          _CircleButton(
                            icon: Icons.center_focus_strong,
                            onPressed: () {
                              HapticFeedback.lightImpact();
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                // Instructions Above Frame
                Container(
                  margin: const EdgeInsets.only(bottom: 24),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.6),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.1),
                    ),
                  ),
                  child: Text(
                    AppStrings.alignMeter,
                    style: AppTextStyles.bodyMd.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w500,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
                const Spacer(),
                // Status Text
                BlocBuilder<ScannerCubit, ScannerState>(
                  builder: (context, state) {
                    if (state.status == ScannerStatus.processing) {
                      return Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.4),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.secondaryFixed,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              AppStrings.processing,
                              style: AppTextStyles.bodySm.copyWith(
                                color: Colors.white70,
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.document_scanner,
                            size: 16,
                            color: AppColors.secondaryFixed,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            AppStrings.autoDetecting,
                            style: AppTextStyles.bodySm.copyWith(
                              color: Colors.white70,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                // Capture Button Area
                Container(
                  padding: const EdgeInsets.only(bottom: 32, top: 16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        AppColors.primary.withOpacity(0.9),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: BlocConsumer<ScannerCubit, ScannerState>(
                    listener: (context, state) {
                      if (state.status == ScannerStatus.capturing) {
                        HapticFeedback.heavyImpact();
                        _triggerFlash();
                      }
                      if (state.status == ScannerStatus.success) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            backgroundColor: AppColors.secondary,
                            content: Text(
                              '${AppStrings.meterId}: ${state.result!.meterId} | ${AppStrings.currentReading}: ${state.result!.currentReading.toStringAsFixed(0)}',
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Gallery Action
                          _SecondaryButton(
                            icon: Icons.photo_library,
                            onPressed: () {},
                          ),
                          const SizedBox(width: 32),
                          // Primary Capture Button
                          GestureDetector(
                            onTap: state.status == ScannerStatus.processing
                                ? null
                                : () => context.read<ScannerCubit>().captureAndSubmit(),
                            child: Container(
                              width: 80,
                              height: 80,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white.withOpacity(0.8),
                                  width: 3,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(4),
                                child: Container(
                                  decoration: const BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Container(
                                      width: 56,
                                      height: 56,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: AppColors.outlineVariant.withOpacity(0.3),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 32),
                          // Manual Entry Action
                          _SecondaryButton(
                            icon: Icons.keyboard,
                            onPressed: () {},
                          ),
                        ],
                      );
                    },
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

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color? iconColor;

  const _CircleButton({
    required this.icon,
    required this.onPressed,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          size: 20,
          color: iconColor ?? Colors.white,
        ),
        style: IconButton.styleFrom(
          backgroundColor: Colors.transparent,
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _SecondaryButton({
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
        ),
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          size: 24,
          color: Colors.white,
        ),
        style: IconButton.styleFrom(
          backgroundColor: Colors.transparent,
          padding: EdgeInsets.zero,
        ),
      ),
    );
  }
}
