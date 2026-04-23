import 'package:equatable/equatable.dart';
import 'package:hello_vibe/features/support/domain/entities/support_category.dart';
import 'package:hello_vibe/features/support/domain/entities/support_ticket.dart';

enum SupportStatus { initial, loading, success, error }

class SupportState extends Equatable {
  final SupportStatus status;
  final List<SupportCategory> categories;
  final List<SupportTicket> tickets;
  final String? errorMessage;

  const SupportState({
    this.status = SupportStatus.initial,
    this.categories = const [],
    this.tickets = const [],
    this.errorMessage,
  });

  SupportState copyWith({
    SupportStatus? status,
    List<SupportCategory>? categories,
    List<SupportTicket>? tickets,
    String? errorMessage,
  }) {
    return SupportState(
      status: status ?? this.status,
      categories: categories ?? this.categories,
      tickets: tickets ?? this.tickets,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, categories, tickets, errorMessage];
}
