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

  final tUsageData = UsageData(
    date: DateTime(2026, 4, 1),
    usage: 30,
    cost: 255000,
  );

  setUp(() {
    repository = MockDashboardRepository();
    cubit = DashboardCubit(repository);
  });

  group('DashboardCubit', () {
    test('initial state is DashboardState with weekly filter', () {
      expect(cubit.state, const DashboardState(filter: FilterType.weekly));
    });

    blocTest<DashboardCubit, DashboardState>(
      'loadData emits loading then success for weekly',
      build: () {
        when(() => repository.getWeeklyUsage()).thenAnswer(
          (_) async => Success([tUsageData]),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadData(),
      expect: () => [
        const DashboardState(isLoading: true),
        DashboardState(isLoading: false, data: [tUsageData]),
      ],
      verify: (_) {
        verify(() => repository.getWeeklyUsage()).called(1);
      },
    );

    blocTest<DashboardCubit, DashboardState>(
      'loadData emits loading then success for monthly',
      build: () {
        when(() => repository.getMonthlyUsage()).thenAnswer(
          (_) async => Success([tUsageData]),
        );
        return cubit;
      },
      seed: () => const DashboardState(filter: FilterType.monthly),
      act: (cubit) => cubit.loadData(),
      expect: () => [
        const DashboardState(filter: FilterType.monthly, isLoading: true),
        DashboardState(
          filter: FilterType.monthly,
          isLoading: false,
          data: [tUsageData],
        ),
      ],
    );

    blocTest<DashboardCubit, DashboardState>(
      'loadData emits loading then error on failure',
      build: () {
        when(() => repository.getWeeklyUsage()).thenAnswer(
          (_) async => const Error(ServerFailure('Server error')),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadData(),
      expect: () => [
        const DashboardState(isLoading: true),
        const DashboardState(
          isLoading: false,
          errorMessage: 'Server error',
        ),
      ],
    );

    blocTest<DashboardCubit, DashboardState>(
      'changeFilter with same filter does nothing',
      build: () => cubit,
      act: (cubit) => cubit.changeFilter(FilterType.weekly),
      expect: () => <DashboardState>[],
    );

    blocTest<DashboardCubit, DashboardState>(
      'changeFilter with different filter triggers loadData',
      build: () {
        when(() => repository.getMonthlyUsage()).thenAnswer(
          (_) async => Success([tUsageData]),
        );
        return cubit;
      },
      act: (cubit) => cubit.changeFilter(FilterType.monthly),
      expect: () => [
        const DashboardState(filter: FilterType.monthly),
        const DashboardState(filter: FilterType.monthly, isLoading: true),
        DashboardState(
          filter: FilterType.monthly,
          isLoading: false,
          data: [tUsageData],
        ),
      ],
    );
  });
}
