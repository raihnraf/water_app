import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/profile/domain/entities/user_profile.dart';

abstract class ProfileRepository {
  Future<Result<UserProfile>> getProfile();
}
