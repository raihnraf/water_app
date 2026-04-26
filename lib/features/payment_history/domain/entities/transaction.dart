import 'package:equatable/equatable.dart';

enum TransactionStatus { unpaid, paid, received }

class Transaction extends Equatable {
  final String id;
  final String title;
  final double amount;
  final TransactionStatus status;
  final DateTime? date;

  const Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.status,
    this.date,
  });

  @override
  List<Object?> get props => [
        id,
        title,
        amount,
        status,
        date,
      ];
}
