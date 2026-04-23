import 'package:hello_vibe/features/payment/domain/entities/bill.dart';

class BillModel extends Bill {
  const BillModel({
    required super.id,
    required super.customerName,
    required super.period,
    required super.amount,
    required super.dueDate,
    super.isPaid,
    super.usage,
  });

  factory BillModel.fromJson(Map<String, dynamic> json) {
    return BillModel(
      id: json['id'] as String,
      customerName: json['customerName'] as String,
      period: json['period'] as String,
      amount: (json['amount'] as num).toDouble(),
      dueDate: DateTime.parse(json['dueDate'] as String),
      isPaid: json['isPaid'] as bool? ?? false,
      usage: (json['usage'] as num?)?.toDouble() ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customerName': customerName,
      'period': period,
      'amount': amount,
      'dueDate': dueDate.toIso8601String(),
      'isPaid': isPaid,
      'usage': usage,
    };
  }
}
