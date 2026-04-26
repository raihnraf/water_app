import 'package:flutter/material.dart';

class DecorativeBlob extends StatelessWidget {
  final Color color;
  final double size;
  final double top;
  final double? left;
  final double? right;
  final double? bottom;
  final double blurSigma;

  const DecorativeBlob({
    super.key,
    required this.color,
    this.size = 200,
    this.top = 0,
    this.left,
    this.right,
    this.bottom,
    this.blurSigma = 60,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: left,
      right: right,
      bottom: bottom,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      ),
    );
  }
}
