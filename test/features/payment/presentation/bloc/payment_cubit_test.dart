import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:water_app/core/errors/failures.dart';
import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/payment/domain/entities/bill.dart';
import 'package:water_app/features/payment/domain/repositories/payment_repository.dart';
import 'package:water_app/features/payment/presentation/bloc/payment_cubit.dart';
import 'package:water_app/features/payment/presentation/bloc/payment_state.dart';

class MockPaymentRepository extends Mock implements PaymentRepository {}

void main() {
  late MockPaymentRepository repository;
  late PaymentCubit cubit;

  final testBill = Bill(
    id: 'BILL-001',
    customerName: 'Budi Santoso',
    period: 'Maret 2024',
    amount: 150000,
    dueDate: DateTime(2024, 4, 15),
    isPaid: false,
    usage: 18.5,
  );

  setUp(() {
    repository = MockPaymentRepository();
    cubit = PaymentCubit(repository);
  });

  tearDown(() {
    cubit.close();
  });

  group('PaymentCubit', () {
    test('initial state has no bill and is not paying', () {
      expect(cubit.state.bill, isNull);
      expect(cubit.state.status, PaymentStatus.initial);
      expect(cubit.state.isPaying, isFalse);
      expect(cubit.state.paymentCompleted, isFalse);
    });

    blocTest<PaymentCubit, PaymentState>(
      'emits [loading, success] when loadBill succeeds',
      setUp: () {
        when(() => repository.getCurrentBill())
            .thenAnswer((_) async => Success(testBill));
      },
      build: () => cubit,
      act: (cubit) => cubit.loadBill(),
      expect: () => [
        const PaymentState(status: PaymentStatus.loading),
        PaymentState(status: PaymentStatus.success, bill: testBill),
      ],
    );

    blocTest<PaymentCubit, PaymentState>(
      'emits [loading, error] when loadBill fails',
      setUp: () {
        when(() => repository.getCurrentBill())
            .thenAnswer((_) async => Error<Bill>(const ServerFailure('Bill not found')));
      },
      build: () => cubit,
      act: (cubit) => cubit.loadBill(),
      expect: () => [
        const PaymentState(status: PaymentStatus.loading),
        const PaymentState(
          status: PaymentStatus.error,
          errorMessage: 'Bill not found',
        ),
      ],
    );

    blocTest<PaymentCubit, PaymentState>(
      'emits [paying, completed] when pay succeeds',
      setUp: () {
        when(() => repository.getCurrentBill())
            .thenAnswer((_) async => Success(testBill));
        when(() => repository.processPayment(any()))
            .thenAnswer((_) async => const Success(true));
      },
      build: () => cubit,
      act: (cubit) async {
        await cubit.loadBill();
        await cubit.pay();
      },
      verify: (cubit) {
        expect(cubit.state.isPaying, isFalse);
        expect(cubit.state.paymentCompleted, isTrue);
        expect(cubit.state.referenceNumber, startsWith('TRX-'));
      },
    );

    blocTest<PaymentCubit, PaymentState>(
      'emits [paying, error] when pay fails',
      setUp: () {
        when(() => repository.getCurrentBill())
            .thenAnswer((_) async => Success(testBill));
        when(() => repository.processPayment(any()))
            .thenAnswer((_) async => Error<bool>(const ServerFailure('Payment declined')));
      },
      build: () => cubit,
      act: (cubit) async {
        await cubit.loadBill();
        await cubit.pay();
      },
      expect: () => [
        const PaymentState(status: PaymentStatus.loading),
        PaymentState(status: PaymentStatus.success, bill: testBill),
        PaymentState(status: PaymentStatus.success, bill: testBill, isPaying: true),
        PaymentState(
          status: PaymentStatus.success,
          bill: testBill,
          isPaying: false,
          errorMessage: 'Payment declined',
        ),
      ],
    );

    blocTest<PaymentCubit, PaymentState>(
      'does nothing when pay is called without a bill',
      build: () => cubit,
      act: (cubit) => cubit.pay(),
      expect: () => [],
    );

    test('resetPaymentCompleted sets paymentCompleted to false', () {
      cubit.emit(const PaymentState(paymentCompleted: true));
      cubit.resetPaymentCompleted();
      expect(cubit.state.paymentCompleted, isFalse);
    });
  });
}
