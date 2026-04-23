import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/payment/data/models/bill_model.dart';
import 'package:hello_vibe/features/payment/domain/entities/bill.dart';
import 'package:hello_vibe/features/payment/domain/repositories/payment_repository.dart';

class MockPaymentRepositoryImpl implements PaymentRepository {
  @override
  Future<Result<Bill>> getCurrentBill() async {
    await Future.delayed(const Duration(milliseconds: 600));
    return Success(
      BillModel(
        id: 'BILL-001',
        customerName: 'Budi Santoso',
        period: 'Oktober 2026',
        amount: 452500,
        dueDate: DateTime(2026, 11, 15),
        isPaid: false,
        usage: 32,
      ),
    );
  }

  @override
  Future<Result<bool>> processPayment(String billId) async {
    await Future.delayed(const Duration(seconds: 2));
    return const Success(true);
  }
}
