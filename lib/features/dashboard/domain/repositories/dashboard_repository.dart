import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/dashboard/domain/entities/usage_data.dart';

abstract class DashboardRepository {
  Future<Result<List<UsageData>>> getWeeklyUsage();
  Future<Result<List<UsageData>>> getMonthlyUsage();
}
