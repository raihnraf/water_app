import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/constants/app_text_styles.dart';
import 'package:water_app/features/support/domain/entities/support_ticket.dart';

class TicketList extends StatelessWidget {
  final List<SupportTicket> tickets;

  const TicketList({super.key, required this.tickets});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: tickets.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final ticket = tickets[index];
        return _TicketItem(ticket: ticket);
      },
    );
  }
}

class _TicketItem extends StatelessWidget {
  final SupportTicket ticket;

  const _TicketItem({required this.ticket});

  String get _formattedDate {
    final now = DateTime.now();
    final diff = now.difference(ticket.updatedAt);

    if (diff.inMinutes < 60) {
      return 'Diperbarui ${diff.inMinutes} menit yang lalu';
    } else if (diff.inHours < 24) {
      return 'Diperbarui ${diff.inHours} jam yang lalu';
    } else if (diff.inDays < 7) {
      return 'Diperbarui ${diff.inDays} hari yang lalu';
    } else {
      return 'Diperbarui ${DateFormat('dd MMM yyyy', 'id_ID').format(ticket.updatedAt)}';
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusBgColor = ticket.isResolved
        ? AppColors.surfaceContainerHighest
        : AppColors.errorContainer.withOpacity(0.2);
    final statusTextColor = ticket.isResolved
        ? AppColors.onSurfaceVariant
        : AppColors.error;

    return Material(
      color: AppColors.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: AppColors.outlineVariant.withOpacity(0.3),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryContainer.withOpacity(0.04),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          ticket.id,
                          style: AppTextStyles.labelCaps.copyWith(
                            color: AppColors.outline,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: statusBgColor,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            ticket.isResolved ? AppStrings.resolved : AppStrings.inProgress,
                            style: AppTextStyles.labelCaps.copyWith(
                              fontSize: 10,
                              color: statusTextColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      ticket.title,
                      style: AppTextStyles.bodyMd.copyWith(
                        fontWeight: FontWeight.w500,
                        color: AppColors.primary,
                        decoration: ticket.isResolved
                            ? TextDecoration.lineThrough
                            : null,
                        decorationColor: AppColors.outlineVariant,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _formattedDate,
                      style: AppTextStyles.bodySm.copyWith(
                        color: ticket.isResolved
                            ? AppColors.outline
                            : AppColors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.chevron_right,
                color: AppColors.outline,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
