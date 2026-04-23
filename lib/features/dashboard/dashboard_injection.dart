import 'package:get_it/get_it.dart';
import 'package:water_app/features/dashboard/data/repositories/mock_dashboard_repository_impl.dart';
import 'package:water_app/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:water_app/features/dashboard/presentation/bloc/dashboard_cubit.dart';

void initDashboardFeature() {
  final sl = GetIt.instance;

  sl.registerLazySingleton<DashboardRepository>(
    () => MockDashboardRepositoryImpl(),
  );
  sl.registerFactory(() => DashboardCubit(sl()));
}
