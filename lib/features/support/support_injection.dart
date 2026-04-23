import 'package:get_it/get_it.dart';
import 'package:water_app/features/support/data/repositories/mock_support_repository_impl.dart';
import 'package:water_app/features/support/domain/repositories/support_repository.dart';
import 'package:water_app/features/support/presentation/bloc/support_cubit.dart';

void initSupportFeature() {
  final sl = GetIt.instance;

  sl.registerLazySingleton<SupportRepository>(
    () => MockSupportRepositoryImpl(),
  );
  sl.registerFactory(() => SupportCubit(sl()));
}
