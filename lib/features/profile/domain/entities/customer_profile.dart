import 'package:equatable/equatable.dart';

class CustomerProfile extends Equatable {
  final String userId;
  final String customerNumber;
  final String address;
  final double? lastBillAmount;
  final DateTime? lastBillDate;

  const CustomerProfile({
    required this.userId,
    required this.customerNumber,
    required this.address,
    this.lastBillAmount,
    this.lastBillDate,
  });

  @override
  List<Object?> get props => [
        userId,
        customerNumber,
        address,
        lastBillAmount,
        lastBillDate,
      ];
}
