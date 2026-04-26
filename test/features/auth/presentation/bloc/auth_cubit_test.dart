import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:water_app/core/errors/failures.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/auth/domain/entities/user.dart';
import 'package:water_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:water_app/features/auth/presentation/bloc/auth_cubit.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late MockAuthRepository repository;
  late AuthCubit cubit;

  const testUser = User(
    id: 'USR-001',
    name: 'Rina Wulandari',
    email: 'rina.wulandari@email.co.id',
    phone: '+62 812-9876-5432',
    isVerified: true,
  );

  setUp(() {
    repository = MockAuthRepository();
    cubit = AuthCubit(repository);
  });

  tearDown(() {
    cubit.close();
  });

  group('AuthCubit', () {
    test('initial state is unauthenticated', () {
      expect(cubit.state.status, AuthStatus.unauthenticated);
      expect(cubit.state.user, isNull);
    });

    blocTest<AuthCubit, AuthState>(
      'emits [loading, authenticated] when login succeeds',
      setUp: () {
        when(() => repository.login(phone: any(named: 'phone')))
            .thenAnswer((_) async => const Success(testUser));
      },
      build: () => cubit,
      act: (cubit) => cubit.login(phone: '+62 812-9876-5432'),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        const AuthState(status: AuthStatus.authenticated, user: testUser),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [loading, unauthenticated] when login fails',
      setUp: () {
        when(() => repository.login(phone: any(named: 'phone')))
            .thenAnswer((_) async => Error<User>(const ServerFailure('Login failed')));
      },
      build: () => cubit,
      act: (cubit) => cubit.login(phone: '+62 812-9876-5432'),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        const AuthState(status: AuthStatus.unauthenticated),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [loading, authenticated] when loginWithWhatsApp succeeds',
      setUp: () {
        when(() => repository.loginWithWhatsApp(phone: any(named: 'phone')))
            .thenAnswer((_) async => const Success(testUser));
      },
      build: () => cubit,
      act: (cubit) => cubit.loginWithWhatsApp(phone: '+62 812-9876-5432'),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        const AuthState(status: AuthStatus.authenticated, user: testUser),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [loading, authenticated] when loginWithGoogle succeeds',
      setUp: () {
        when(() => repository.loginWithGoogle())
            .thenAnswer((_) async => const Success(testUser));
      },
      build: () => cubit,
      act: (cubit) => cubit.loginWithGoogle(),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        const AuthState(status: AuthStatus.authenticated, user: testUser),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'emits [unauthenticated] when logout is called',
      setUp: () {
        when(() => repository.logout()).thenAnswer((_) async {});
      },
      build: () => cubit,
      act: (cubit) => cubit.logout(),
      expect: () => [
        const AuthState(status: AuthStatus.unauthenticated),
      ],
    );
  });
}
