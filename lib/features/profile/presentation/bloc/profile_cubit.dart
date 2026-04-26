import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/profile/domain/entities/customer_profile.dart';
import 'package:water_app/features/profile/domain/repositories/profile_repository.dart';

enum ProfileStatus { initial, loading, success, error }

class ProfileState extends Equatable {
  final ProfileStatus status;
  final CustomerProfile? profile;
  final String? errorMessage;

  const ProfileState({
    this.status = ProfileStatus.initial,
    this.profile,
    this.errorMessage,
  });

  ProfileState copyWith({
    ProfileStatus? status,
    Object? profile = _sentinel,
    Object? errorMessage = _sentinel,
  }) {
    return ProfileState(
      status: status ?? this.status,
      profile: profile == _sentinel ? this.profile : profile as CustomerProfile?,
      errorMessage:
          errorMessage == _sentinel ? this.errorMessage : errorMessage as String?,
    );
  }

  static const _sentinel = Object();

  @override
  List<Object?> get props => [status, profile, errorMessage];
}

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileRepository _repository;

  ProfileCubit(this._repository) : super(const ProfileState());

  Future<void> loadProfile() async {
    emit(state.copyWith(status: ProfileStatus.loading));
    final result = await _repository.getProfile();
    switch (result) {
      case Success<CustomerProfile>():
        emit(state.copyWith(
          status: ProfileStatus.success,
          profile: result.data,
        ));
      case Error<CustomerProfile>():
        emit(state.copyWith(
          status: ProfileStatus.error,
          errorMessage: result.failure.message,
        ));
    }
  }
}
