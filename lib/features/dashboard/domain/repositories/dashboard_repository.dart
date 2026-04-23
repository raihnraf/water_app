import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/dashboard/domain/entities/usage_data.dart';

abstract class DashboardRepository {
  Future<Result<List<UsageData>>> getWeeklyUsage();
  Future<Result<List<UsageData>>> getMonthlyUsage();
}
