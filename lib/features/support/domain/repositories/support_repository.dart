import 'package:hello_vibe/core/utils/result.dart';
import 'package:hello_vibe/features/support/domain/entities/support_category.dart';
import 'package:hello_vibe/features/support/domain/entities/support_ticket.dart';

abstract class SupportRepository {
  Future<Result<List<SupportCategory>>> getCategories();
  Future<Result<List<SupportTicket>>> getTickets();
}
