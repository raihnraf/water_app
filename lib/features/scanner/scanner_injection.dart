import 'package:get_it/get_it.dart';
import 'package:water_app/features/scanner/data/repositories/mock_scanner_repository_impl.dart';
import 'package:water_app/features/scanner/domain/repositories/scanner_repository.dart';
import 'package:water_app/features/scanner/presentation/bloc/scanner_cubit.dart';

void initScannerFeature() {
  final sl = GetIt.instance;

  sl.registerLazySingleton<ScannerRepository>(
    () => MockScannerRepositoryImpl(),
  );
  sl.registerFactory(() => ScannerCubit(sl()));
}
