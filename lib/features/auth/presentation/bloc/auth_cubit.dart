import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hello_vibe/features/auth/domain/entities/user.dart';

enum AuthStatus { initial, authenticated, unauthenticated }

class AuthState extends Equatable {
  final AuthStatus status;
  final User? user;

  const AuthState({
    this.status = AuthStatus.unauthenticated,
    this.user,
  });

  AuthState copyWith({
    AuthStatus? status,
    User? user,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: user ?? this.user,
    );
  }

  @override
  List<Object?> get props => [status, user];
}

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthState());

  Future<void> login() async {
    await Future.delayed(const Duration(milliseconds: 800));
    emit(
      state.copyWith(
        status: AuthStatus.authenticated,
        user: const User(
          id: 'USR-001',
          name: 'Rina Wulandari',
          email: 'rina.wulandari@email.co.id',
          phone: '+62 812-9876-5432',
          isVerified: true,
        ),
      ),
    );
  }

  void logout() {
    emit(const AuthState(status: AuthStatus.unauthenticated));
  }
}
