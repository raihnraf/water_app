import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/profile/domain/entities/customer_profile.dart';
import 'package:water_app/features/profile/domain/repositories/profile_repository.dart';

class MockProfileRepositoryImpl implements ProfileRepository {
  @override
  Future<Result<CustomerProfile>> getProfile() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return Success(CustomerProfile(
      userId: 'USR-001',
      customerNumber: 'PEL-2024-00123',
      address: 'Jl. Merdeka No. 45, Bandung',
      lastBillAmount: 185000,
      lastBillDate: DateTime(2026, 3, 15),
    ));
  }
}
