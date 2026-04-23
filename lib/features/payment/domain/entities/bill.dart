import 'package:equatable/equatable.dart';

class Bill extends Equatable {
  final String id;
  final String customerName;
  final String period;
  final double amount;
  final DateTime dueDate;
  final bool isPaid;
  final double usage; // in cubic meters

  const Bill({
    required this.id,
    required this.customerName,
    required this.period,
    required this.amount,
    required this.dueDate,
    this.isPaid = false,
    this.usage = 0,
  });

  @override
  List<Object?> get props => [id, customerName, period, amount, dueDate, isPaid, usage];
}
