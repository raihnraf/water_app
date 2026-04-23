import 'package:water_app/core/utils/result.dart';
import 'package:water_app/features/support/domain/entities/support_category.dart';
import 'package:water_app/features/support/domain/entities/support_ticket.dart';

abstract class SupportRepository {
  Future<Result<List<SupportCategory>>> getCategories();
  Future<Result<List<SupportTicket>>> getTickets();
}
