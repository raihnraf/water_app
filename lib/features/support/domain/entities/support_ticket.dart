import 'package:equatable/equatable.dart';

enum SupportTicketStatus { inProgress, resolved }

class SupportTicket extends Equatable {
  final String id;
  final String title;
  final SupportTicketStatus status;
  final DateTime updatedAt;

  bool get isResolved => status == SupportTicketStatus.resolved;

  const SupportTicket({
    required this.id,
    required this.title,
    required this.status,
    required this.updatedAt,
  });

  @override
  List<Object?> get props => [id, title, status, updatedAt];
}
