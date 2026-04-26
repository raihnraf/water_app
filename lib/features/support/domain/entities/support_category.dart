import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class SupportCategory extends Equatable {
  final String id;
  final String label;
  final String iconName;
  final String description;
  final List<Color> gradientColors;

  const SupportCategory({
    required this.id,
    required this.label,
    required this.iconName,
    this.description = '',
    this.gradientColors = const [Color(0xFF0066CC), Color(0xFF003366)],
  });

  @override
  List<Object?> get props => [id, label, iconName, description, gradientColors];
}
