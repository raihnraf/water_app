import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? photoUrl;
  final bool isVerified;
  final String customerNumber;
  final String address;
  final String? lastBillAmount;
  final String? lastBillPeriod;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.photoUrl,
    this.isVerified = false,
    this.customerNumber = '',
    this.address = '',
    this.lastBillAmount,
    this.lastBillPeriod,
  });

  @override
  List<Object?> get props => [
        id,
        name,
        email,
        phone,
        photoUrl,
        isVerified,
        customerNumber,
        address,
        lastBillAmount,
        lastBillPeriod,
      ];
}
