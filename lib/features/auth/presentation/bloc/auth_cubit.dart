import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/auth/domain/entities/user.dart';
import 'package:water_app/features/auth/domain/repositories/auth_repository.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated }

class AuthState extends Equatable {
  final AuthStatus status;
  final User? user;

  const AuthState({
    this.status = AuthStatus.unauthenticated,
    this.user,
  });

  AuthState copyWith({
    AuthStatus? status,
    Object? user = _sentinel,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user == _sentinel ? this.user : user as User?,
    );
  }

  static const _sentinel = Object();

  @override
  List<Object?> get props => [status, user];
}

class AuthCubit extends Cubit<AuthState> {
  final AuthRepository repository;

  AuthCubit(this.repository) : super(const AuthState());

  Future<void> login({required String phone}) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await repository.login(phone: phone);
    switch (result) {
      case Success<User>():
        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
            user: result.data,
          ),
        );
      case Error<User>():
        emit(state.copyWith(status: AuthStatus.unauthenticated));
    }
  }

  Future<void> loginWithWhatsApp({required String phone}) async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await repository.loginWithWhatsApp(phone: phone);
    switch (result) {
      case Success<User>():
        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
            user: result.data,
          ),
        );
      case Error<User>():
        emit(state.copyWith(status: AuthStatus.unauthenticated));
    }
  }

  Future<void> loginWithGoogle() async {
    emit(state.copyWith(status: AuthStatus.loading));
    final result = await repository.loginWithGoogle();
    switch (result) {
      case Success<User>():
        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
            user: result.data,
          ),
        );
      case Error<User>():
        emit(state.copyWith(status: AuthStatus.unauthenticated));
    }
  }

  Future<void> logout() async {
    await repository.logout();
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }
}
