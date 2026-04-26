import 'package:equatable/equatable.dart';

class Balance extends Equatable {
  final double currentBalance;
  final DateTime dueDate;
  final bool isOverdue;

  const Balance({
    required this.currentBalance,
    required this.dueDate,
    this.isOverdue = false,
  });

  @override
  List<Object?> get props => [currentBalance, dueDate, isOverdue];
}
