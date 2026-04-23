import 'package:equatable/equatable.dart';

class SupportCategory extends Equatable {
  final String id;
  final String label;
  final String iconName;

  const SupportCategory({
    required this.id,
    required this.label,
    required this.iconName,
  });

  @override
  List<Object?> get props => [id, label, iconName];
}
