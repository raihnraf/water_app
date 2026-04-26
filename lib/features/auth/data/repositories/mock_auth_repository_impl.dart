import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/auth/domain/entities/user.dart';
import 'package:water_app/features/auth/domain/repositories/auth_repository.dart';

class MockAuthRepositoryImpl implements AuthRepository {
  @override
  Future<Result<User>> login({required String phone}) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return Success(
      const User(
        id: 'USR-001',
        name: 'Rina Wulandari',
        email: 'rina.wulandari@email.co.id',
        phone: '+62 812-9876-5432',
        isVerified: true,
      ),
    );
  }

  @override
  Future<Result<User>> loginWithWhatsApp({required String phone}) async {
    await Future.delayed(const Duration(milliseconds: 800));
    return Success(
      User(
        id: 'USR-002',
        name: 'Agus Prasetyo',
        email: 'agus.prasetyo@email.co.id',
        phone: phone,
        isVerified: true,
      ),
    );
  }

  @override
  Future<Result<User>> loginWithGoogle() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return Success(
      const User(
        id: 'USR-003',
        name: 'Dewi Sartika',
        email: 'dewi.sartika@gmail.com',
        phone: '+62 813-5555-1234',
        photoUrl: 'https://i.pravatar.cc/150?img=5',
        isVerified: true,
      ),
    );
  }

  @override
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 200));
  }
}
