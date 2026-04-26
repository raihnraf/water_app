import 'package:get_it/get_it.dart';
import 'package:water_app/features/profile/data/repositories/mock_profile_repository_impl.dart';
import 'package:water_app/features/profile/domain/repositories/profile_repository.dart';
import 'package:water_app/features/profile/presentation/bloc/profile_cubit.dart';

void initProfileFeature() {
  final sl = GetIt.instance;
  sl.registerLazySingleton<ProfileRepository>(() => MockProfileRepositoryImpl());
  sl.registerFactory(() => ProfileCubit(sl()));
}
