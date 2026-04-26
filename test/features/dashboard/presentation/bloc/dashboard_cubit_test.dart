import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:water_app/core/errors/failures.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/dashboard/domain/entities/usage_data.dart';
import 'package:water_app/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:water_app/features/dashboard/presentation/bloc/dashboard_cubit.dart';
import 'package:water_app/features/dashboard/presentation/bloc/dashboard_state.dart';

class MockDashboardRepository extends Mock implements DashboardRepository {}

void main() {
  late MockDashboardRepository repository;
  late DashboardCubit cubit;

  final testUsageData = [
    UsageData(date: DateTime(2024, 3, 1), usage: 1.2, cost: 10200),
    UsageData(date: DateTime(2024, 3, 2), usage: 0.9, cost: 7650),
  ];

  setUp(() {
    repository = MockDashboardRepository();
    cubit = DashboardCubit(repository);
  });

  tearDown(() {
    cubit.close();
  });

  group('DashboardCubit', () {
    test('initial state is weekly filter with empty data', () {
      expect(cubit.state.filter, FilterType.weekly);
      expect(cubit.state.data, isEmpty);
      expect(cubit.state.isLoading, isFalse);
      expect(cubit.state.errorMessage, isNull);
    });

    blocTest<DashboardCubit, DashboardState>(
      'emits [loading, loaded] when loadData succeeds with weekly filter',
      setUp: () {
        when(() => repository.getWeeklyUsage())
            .thenAnswer((_) async => Success(testUsageData));
      },
      build: () => cubit,
      act: (cubit) => cubit.loadData(),
      expect: () => [
        DashboardState(isLoading: true),
        DashboardState(isLoading: false, data: testUsageData),
      ],
    );

    blocTest<DashboardCubit, DashboardState>(
      'emits [loading, error] when loadData fails',
      setUp: () {
        when(() => repository.getWeeklyUsage())
            .thenAnswer((_) async => Error<List<UsageData>>(const ServerFailure('Network error')));
      },
      build: () => cubit,
      act: (cubit) => cubit.loadData(),
      expect: () => [
        DashboardState(isLoading: true),
        const DashboardState(isLoading: false, errorMessage: 'Network error'),
      ],
    );

    blocTest<DashboardCubit, DashboardState>(
      'emits [loading, loaded] when loadData succeeds with monthly filter',
      setUp: () {
        when(() => repository.getMonthlyUsage())
            .thenAnswer((_) async => Success(testUsageData));
      },
      build: () => cubit,
      act: (cubit) => cubit.changeFilter(FilterType.monthly),
      expect: () => [
        const DashboardState(filter: FilterType.monthly),
        const DashboardState(filter: FilterType.monthly, isLoading: true),
        DashboardState(filter: FilterType.monthly, data: testUsageData),
      ],
    );

    blocTest<DashboardCubit, DashboardState>(
      'does not emit when changeFilter is called with same filter',
      setUp: () {
        when(() => repository.getWeeklyUsage())
            .thenAnswer((_) async => Success(testUsageData));
      },
      build: () => cubit,
      act: (cubit) => cubit.changeFilter(FilterType.weekly),
      expect: () => [],
    );
  });
}
