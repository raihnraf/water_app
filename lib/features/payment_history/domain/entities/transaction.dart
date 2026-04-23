import 'package:equatable/equatable.dart';

class Transaction extends Equatable {
  final String id;
  final String title;
  final String subtitle;
  final String amount;
  final bool isNegative;
  final String status; // 'unpaid' | 'paid' | 'received'
  final String? statusLabel;
  final String? date;
  final String iconName;
  final bool isDimmed;

  const Transaction({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    this.isNegative = false,
    required this.status,
    this.statusLabel,
    this.date,
    required this.iconName,
    this.isDimmed = false,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        subtitle,
        amount,
        isNegative,
        status,
        statusLabel,
        date,
        iconName,
        isDimmed,
      ];
}
