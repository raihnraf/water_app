import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hello_vibe/features/profile/domain/entities/user_profile.dart';

enum ProfileStatus { initial, loading, success, error }

class ProfileState extends Equatable {
  final ProfileStatus status;
  final UserProfile? profile;
  final String? errorMessage;

  const ProfileState({
    this.status = ProfileStatus.initial,
    this.profile,
    this.errorMessage,
  });

  ProfileState copyWith({
    ProfileStatus? status,
    UserProfile? profile,
    String? errorMessage,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile ?? this.profile,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, profile, errorMessage];
}

class ProfileCubit extends Cubit<ProfileState> {
  ProfileCubit() : super(const ProfileState());

  Future<void> loadProfile() async {
    emit(state.copyWith(status: ProfileStatus.loading));
    await Future.delayed(const Duration(milliseconds: 600));
    emit(
      state.copyWith(
        status: ProfileStatus.success,
        profile: const UserProfile(
          id: 'USR-001',
          name: 'Rini Wulandari',
          email: 'rini.wulandari@email.co.id',
          phone: '+62 812-9876-5432',
          isVerified: true,
          customerNumber: 'PEL-2024-00123',
          address: 'Jl. Merdeka No. 45, Bandung',
          lastBillAmount: 'Rp185.000',
          lastBillPeriod: 'Mar 2026',
        ),
      ),
    );
  }
}
