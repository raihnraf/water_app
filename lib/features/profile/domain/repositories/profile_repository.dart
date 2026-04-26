import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/profile/domain/entities/customer_profile.dart';

abstract class ProfileRepository {
  Future<Result<CustomerProfile>> getProfile();
}
