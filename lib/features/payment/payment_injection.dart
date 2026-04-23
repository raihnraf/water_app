import 'package:get_it/get_it.dart';
import 'package:hello_vibe/features/payment/data/repositories/mock_payment_repository_impl.dart';
import 'package:hello_vibe/features/payment/domain/repositories/payment_repository.dart';
import 'package:hello_vibe/features/payment/presentation/bloc/payment_cubit.dart';

void initPaymentFeature() {
  final sl = GetIt.instance;

  sl.registerLazySingleton<PaymentRepository>(
    () => MockPaymentRepositoryImpl(),
  );
  sl.registerFactory(() => PaymentCubit(sl()));
}
