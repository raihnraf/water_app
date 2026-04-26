import 'package:equatable/equatable.dart';

class SupportCategory extends Equatable {
  final String id;
  final String label;
  final String description;

  const SupportCategory({
    required this.id,
    required this.label,
    this.description = '',
  });

  @override
  List<Object?> get props => [id, label, description];
}
