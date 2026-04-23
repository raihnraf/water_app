import 'dart:math';
import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/dashboard/data/models/usage_data_model.dart';
import 'package:hello_vibe/features/dashboard/domain/entities/usage_data.dart';
import 'package:hello_vibe/features/dashboard/domain/repositories/dashboard_repository.dart';

class MockDashboardRepositoryImpl implements DashboardRepository {
  @override
  Future<Result<List<UsageData>>> getWeeklyUsage() async {
    await Future.delayed(const Duration(milliseconds: 800));
    final now = DateTime.now();
    // Mock realistic daily water usage in cubic meters for a household
    final usages = [1.2, 0.9, 1.5, 1.3, 1.1, 2.1, 1.8];
    final data = List.generate(7, (index) {
      final day = now.subtract(Duration(days: 6 - index));
      final usage = usages[index];
      return UsageDataModel(
        date: day,
        usage: usage,
        cost: usage * 8500,
      );
    });
    return Success(data);
  }

  @override
  Future<Result<List<UsageData>>> getMonthlyUsage() async {
    await Future.delayed(const Duration(milliseconds: 800));
    final now = DateTime.now();
    final data = List.generate(6, (index) {
      final month = now.subtract(Duration(days: 30 * (5 - index)));
      final usage = 25 + Random().nextInt(35).toDouble();
      return UsageDataModel(
        date: month,
        usage: usage,
        cost: usage * 8500,
      );
    });
    return Success(data);
  }
}
