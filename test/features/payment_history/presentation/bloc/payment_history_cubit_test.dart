import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:water_app/core/errors/failures.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/payment_history/domain/entities/balance.dart';
import 'package:water_app/features/payment_history/domain/entities/transaction.dart';
import 'package:water_app/features/payment_history/domain/repositories/payment_history_repository.dart';
import 'package:water_app/features/payment_history/presentation/bloc/payment_history_cubit.dart';
import 'package:water_app/features/payment_history/presentation/bloc/payment_history_state.dart';

class MockPaymentHistoryRepository extends Mock implements PaymentHistoryRepository {}

void main() {
  late MockPaymentHistoryRepository repository;
  late PaymentHistoryCubit cubit;

  final tBalance = Balance(
    currentBalance: 1850000,
    dueDate: DateTime(2026, 10, 15),
    isOverdue: false,
  );

  final tTransaction = Transaction(
    id: 'trx-1',
    title: 'Gas Bill',
    amount: 450000,
    status: TransactionStatus.unpaid,
    date: DateTime(2026, 10, 1),
  );

  setUp(() {
    repository = MockPaymentHistoryRepository();
    cubit = PaymentHistoryCubit(repository);
  });

  group('PaymentHistoryCubit', () {
    test('initial state is PaymentHistoryState', () {
      expect(cubit.state, const PaymentHistoryState());
    });

    blocTest<PaymentHistoryCubit, PaymentHistoryState>(
      'loadPaymentHistory emits loading then success',
      build: () {
        when(() => repository.getCurrentBalance()).thenAnswer(
          (_) async => Success(tBalance),
        );
        when(() => repository.getTransactions()).thenAnswer(
          (_) async => Success([tTransaction]),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadPaymentHistory(),
      expect: () => [
        const PaymentHistoryState(status: PaymentHistoryStatus.loading),
        PaymentHistoryState(
          status: PaymentHistoryStatus.success,
          balance: tBalance,
          transactions: [tTransaction],
        ),
      ],
    );

    blocTest<PaymentHistoryCubit, PaymentHistoryState>(
      'loadPaymentHistory emits error when balance fails',
      build: () {
        when(() => repository.getCurrentBalance()).thenAnswer(
          (_) async => const Error(ServerFailure('Server error')),
        );
        when(() => repository.getTransactions()).thenAnswer(
          (_) async => Success([tTransaction]),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadPaymentHistory(),
      expect: () => [
        const PaymentHistoryState(status: PaymentHistoryStatus.loading),
        const PaymentHistoryState(
          status: PaymentHistoryStatus.error,
          errorMessage: 'Gagal memuat riwayat pembayaran',
        ),
      ],
    );

    blocTest<PaymentHistoryCubit, PaymentHistoryState>(
      'loadPaymentHistory emits error when transactions fail',
      build: () {
        when(() => repository.getCurrentBalance()).thenAnswer(
          (_) async => Success(tBalance),
        );
        when(() => repository.getTransactions()).thenAnswer(
          (_) async => const Error(ServerFailure('Server error')),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadPaymentHistory(),
      expect: () => [
        const PaymentHistoryState(status: PaymentHistoryStatus.loading),
        const PaymentHistoryState(
          status: PaymentHistoryStatus.error,
          errorMessage: 'Gagal memuat riwayat pembayaran',
        ),
      ],
    );
  });
}
