import 'package:get_it/get_it.dart';
import 'package:water_app/features/auth/data/repositories/mock_auth_repository_impl.dart';
import 'package:water_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:water_app/features/auth/presentation/bloc/auth_cubit.dart';

void initAuthFeature() {
  final sl = GetIt.instance;
  sl.registerLazySingleton<AuthRepository>(() => MockAuthRepositoryImpl());
  sl.registerLazySingleton<AuthCubit>(() => AuthCubit(sl()));
}
