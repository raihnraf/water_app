import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:water_app/core/errors/failures.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/profile/domain/entities/customer_profile.dart';
import 'package:water_app/features/profile/domain/repositories/profile_repository.dart';
import 'package:water_app/features/profile/presentation/bloc/profile_cubit.dart';

class MockProfileRepository extends Mock implements ProfileRepository {}

void main() {
  late MockProfileRepository repository;
  late ProfileCubit cubit;

  final tProfile = CustomerProfile(
    userId: 'USR-001',
    customerNumber: 'PEL-2024-00123',
    address: 'Jl. Merdeka No. 45',
    lastBillAmount: 185000,
    lastBillDate: DateTime(2026, 3, 15),
  );

  setUp(() {
    repository = MockProfileRepository();
    cubit = ProfileCubit(repository);
  });

  group('ProfileCubit', () {
    test('initial state is ProfileState', () {
      expect(cubit.state, const ProfileState());
    });

    blocTest<ProfileCubit, ProfileState>(
      'loadProfile emits loading then success',
      build: () {
        when(() => repository.getProfile()).thenAnswer(
          (_) async => Success(tProfile),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadProfile(),
      expect: () => [
        const ProfileState(status: ProfileStatus.loading),
        ProfileState(status: ProfileStatus.success, profile: tProfile),
      ],
    );

    blocTest<ProfileCubit, ProfileState>(
      'loadProfile emits loading then error on failure',
      build: () {
        when(() => repository.getProfile()).thenAnswer(
          (_) async => const Error(ServerFailure('Network error')),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadProfile(),
      expect: () => [
        const ProfileState(status: ProfileStatus.loading),
        const ProfileState(
          status: ProfileStatus.error,
          errorMessage: 'Network error',
        ),
      ],
    );
  });
}
