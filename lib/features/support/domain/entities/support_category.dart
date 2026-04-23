import 'package:equatable/equatable.dart';

class SupportCategory extends Equatable {
  final String id;
  final String label;
  final String iconName;
  final String description;
  final List<int> gradientColors;

  const SupportCategory({
    required this.id,
    required this.label,
    required this.iconName,
    this.description = '',
    this.gradientColors = const [0xFF0066CC, 0xFF003366],
  });

  @override
  List<Object?> get props => [id, label, iconName, description, gradientColors];
}
