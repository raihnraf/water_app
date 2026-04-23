import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/payment/domain/entities/bill.dart';

abstract class PaymentRepository {
  Future<Result<Bill>> getCurrentBill();
  Future<Result<bool>> processPayment(String billId);
}
