import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/auth/domain/entities/user.dart';

abstract class AuthRepository {
  Future<Result<User>> login({required String phone});
  Future<Result<User>> loginWithWhatsApp({required String phone});
  Future<Result<User>> loginWithGoogle();
  Future<void> logout();
}
