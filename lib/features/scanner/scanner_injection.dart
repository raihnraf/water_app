import 'package:get_it/get_it.dart';
import 'package:hello_vibe/features/scanner/data/repositories/mock_scanner_repository_impl.dart';
import 'package:hello_vibe/features/scanner/domain/repositories/scanner_repository.dart';
import 'package:hello_vibe/features/scanner/presentation/bloc/scanner_cubit.dart';

void initScannerFeature() {
  final sl = GetIt.instance;

  sl.registerLazySingleton<ScannerRepository>(
    () => MockScannerRepositoryImpl(),
  );
  sl.registerFactory(() => ScannerCubit(sl()));
}
