import 'package:flutter/material.dart';

class FlashEffect extends StatelessWidget {
  final bool visible;

  const FlashEffect({super.key, required this.visible});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedOpacity(
        opacity: visible ? 1.0 : 0.0,
        duration: const Duration(milliseconds: 100),
        child: Container(
          color: Colors.white,
        ),
      ),
    );
  }
}
