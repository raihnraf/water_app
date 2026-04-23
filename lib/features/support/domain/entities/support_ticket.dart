import 'package:equatable/equatable.dart';

class SupportTicket extends Equatable {
  final String id;
  final String title;
  final String status; // 'in_progress' | 'resolved'
  final String updatedAt;
  final bool isResolved;

  const SupportTicket({
    required this.id,
    required this.title,
    required this.status,
    required this.updatedAt,
    required this.isResolved,
  });

  @override
  List<Object?> get props => [id, title, status, updatedAt, isResolved];
}
