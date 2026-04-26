import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/profile/domain/entities/user_profile.dart';
import 'package:water_app/features/profile/domain/repositories/profile_repository.dart';

class MockProfileRepositoryImpl implements ProfileRepository {
  @override
  Future<Result<UserProfile>> getProfile() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return const Success(UserProfile(
      id: 'USR-001',
      name: 'Rini Wulandari',
      email: 'rini.wulandari@email.co.id',
      phone: '+62 812-9876-5432',
      isVerified: true,
      customerNumber: 'PEL-2024-00123',
      address: 'Jl. Merdeka No. 45, Bandung',
      lastBillAmount: 'Rp185.000',
      lastBillPeriod: 'Mar 2026',
    ));
  }
}
