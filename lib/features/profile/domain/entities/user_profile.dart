import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String? photoUrl;
  final bool isVerified;

  const UserProfile({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.photoUrl,
    this.isVerified = false,
  });

  @override
  List<Object?> get props => [id, name, email, phone, photoUrl, isVerified];
}
