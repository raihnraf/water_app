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

  final tUser = User(
    id: 'USR-001',
    name: 'Test User',
    email: 'test@email.com',
    phone: '+62 812-9876-5432',
    isVerified: true,
  );

  setUp(() {
    repository = MockAuthRepository();
    cubit = AuthCubit(repository);
  });

  group('AuthCubit', () {
    test('initial state is unauthenticated', () {
      expect(cubit.state, const AuthState(status: AuthStatus.unauthenticated));
    });

    blocTest<AuthCubit, AuthState>(
      'login emits loading then authenticated on success',
      build: () {
        when(() => repository.login(phone: any(named: 'phone'))).thenAnswer(
          (_) async => Success(tUser),
        );
        return cubit;
      },
      act: (cubit) => cubit.login(phone: '+62 812-9876-5432'),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        AuthState(status: AuthStatus.authenticated, user: tUser),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'login emits loading then unauthenticated on failure',
      build: () {
        when(() => repository.login(phone: any(named: 'phone'))).thenAnswer(
          (_) async => const Error(ServerFailure('Login failed')),
        );
        return cubit;
      },
      act: (cubit) => cubit.login(phone: '+62 812-9876-5432'),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        const AuthState(status: AuthStatus.unauthenticated),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'loginWithWhatsApp emits loading then authenticated on success',
      build: () {
        when(() => repository.loginWithWhatsApp(phone: any(named: 'phone'))).thenAnswer(
          (_) async => Success(tUser),
        );
        return cubit;
      },
      act: (cubit) => cubit.loginWithWhatsApp(phone: '+62 812-9876-5432'),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        AuthState(status: AuthStatus.authenticated, user: tUser),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'loginWithGoogle emits loading then authenticated on success',
      build: () {
        when(() => repository.loginWithGoogle()).thenAnswer(
          (_) async => Success(tUser),
        );
        return cubit;
      },
      act: (cubit) => cubit.loginWithGoogle(),
      expect: () => [
        const AuthState(status: AuthStatus.loading),
        AuthState(status: AuthStatus.authenticated, user: tUser),
      ],
    );

    blocTest<AuthCubit, AuthState>(
      'logout emits unauthenticated and clears user',
      build: () {
        when(() => repository.logout()).thenAnswer((_) async {});
        return cubit;
      },
      seed: () => AuthState(status: AuthStatus.authenticated, user: tUser),
      act: (cubit) => cubit.logout(),
      expect: () => [
        const AuthState(status: AuthStatus.unauthenticated),
      ],
      verify: (_) {
        verify(() => repository.logout()).called(1);
      },
    );
  });
}
