import 'package:get_it/get_it.dart';
import 'package:hello_vibe/features/payment_history/data/repositories/mock_payment_history_repository_impl.dart';
import 'package:hello_vibe/features/payment_history/domain/repositories/payment_history_repository.dart';
import 'package:hello_vibe/features/payment_history/presentation/bloc/payment_history_cubit.dart';

void initPaymentHistoryFeature() {
  final sl = GetIt.instance;

  sl.registerLazySingleton<PaymentHistoryRepository>(
    () => MockPaymentHistoryRepositoryImpl(),
  );
  sl.registerFactory(() => PaymentHistoryCubit(sl()));
}
