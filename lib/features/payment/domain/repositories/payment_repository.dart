import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/payment/domain/entities/bill.dart';

abstract class PaymentRepository {
  Future<Result<Bill>> getCurrentBill();
  Future<Result<bool>> processPayment(String billId);
}
