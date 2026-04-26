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

  final tBill = Bill(
    id: 'BILL-001',
    customerName: 'Test User',
    period: 'Apr 2026',
    amount: 452500,
    dueDate: DateTime(2026, 4, 15),
    usage: 45,
  );

  setUp(() {
    repository = MockPaymentRepository();
    cubit = PaymentCubit(repository);
  });

  group('PaymentCubit', () {
    test('initial state is PaymentState', () {
      expect(cubit.state, const PaymentState());
    });

    blocTest<PaymentCubit, PaymentState>(
      'loadBill emits loading then success',
      build: () {
        when(() => repository.getCurrentBill()).thenAnswer(
          (_) async => Success(tBill),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadBill(),
      expect: () => [
        const PaymentState(status: PaymentStatus.loading),
        PaymentState(status: PaymentStatus.success, bill: tBill),
      ],
    );

    blocTest<PaymentCubit, PaymentState>(
      'loadBill emits loading then error on failure',
      build: () {
        when(() => repository.getCurrentBill()).thenAnswer(
          (_) async => const Error(ServerFailure('Service error')),
        );
        return cubit;
      },
      act: (cubit) => cubit.loadBill(),
      expect: () => [
        const PaymentState(status: PaymentStatus.loading),
        const PaymentState(
          status: PaymentStatus.error,
          errorMessage: 'Service error',
        ),
      ],
    );

    blocTest<PaymentCubit, PaymentState>(
      'pay succeeds and sets referenceNumber + paymentCompleted',
      build: () {
        when(() => repository.processPayment('BILL-001')).thenAnswer(
          (_) async => const Success(true),
        );
        return cubit;
      },
      seed: () => PaymentState(status: PaymentStatus.success, bill: tBill),
      act: (cubit) => cubit.pay(),
      expect: () => [
        PaymentState(status: PaymentStatus.success, bill: tBill, isPaying: true),
        predicate<PaymentState>((state) =>
          state.isPaying == false &&
          state.paymentCompleted == true &&
          state.referenceNumber != null &&
          state.referenceNumber!.startsWith('TRX-')),
      ],
      verify: (cubit) {
        final state = cubit.state;
        expect(state.paymentCompleted, isTrue);
        expect(state.referenceNumber, isNotNull);
        expect(state.referenceNumber, startsWith('TRX-'));
      },
    );

    blocTest<PaymentCubit, PaymentState>(
      'pay fails and sets errorMessage',
      build: () {
        when(() => repository.processPayment('BILL-001')).thenAnswer(
          (_) async => const Error(ServerFailure('Payment failed')),
        );
        return cubit;
      },
      seed: () => PaymentState(status: PaymentStatus.success, bill: tBill),
      act: (cubit) => cubit.pay(),
      expect: () => [
        PaymentState(status: PaymentStatus.success, bill: tBill, isPaying: true),
        PaymentState(
          status: PaymentStatus.success,
          bill: tBill,
          isPaying: false,
          errorMessage: 'Payment failed',
        ),
      ],
    );

    blocTest<PaymentCubit, PaymentState>(
      'pay does nothing when bill is null',
      build: () => cubit,
      act: (cubit) => cubit.pay(),
      expect: () => <PaymentState>[],
    );

    test('resetPaymentCompleted sets paymentCompleted to false', () {
      // Manually set state with paymentCompleted=true
      cubit.emit(PaymentState(
        status: PaymentStatus.success,
        bill: tBill,
        referenceNumber: 'TRX-123',
        paymentCompleted: true,
      ));
      cubit.resetPaymentCompleted();
      expect(cubit.state.paymentCompleted, isFalse);
    });
  });
}
