import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/injection_container.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/constants/app_text_styles.dart';
import 'package:water_app/core/widgets/error_retry_view.dart';
import 'package:water_app/core/widgets/main_app_bar.dart';
import 'package:water_app/core/widgets/search_field.dart';
import 'package:water_app/features/support/presentation/bloc/support_cubit.dart';
import 'package:water_app/features/support/presentation/bloc/support_state.dart';
import 'package:water_app/features/support/presentation/widgets/category_grid.dart';
import 'package:water_app/features/support/presentation/widgets/contact_support_section.dart';
import 'package:water_app/features/support/presentation/widgets/ticket_list.dart';

class SupportPage extends StatelessWidget {
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<SupportCubit>()..loadSupportData(),
      child: const _SupportView(),
    );
  }
}

class _SupportView extends StatelessWidget {
  const _SupportView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MainAppBar(),
      body: BlocBuilder<SupportCubit, SupportState>(
        builder: (context, state) {
          if (state.status == SupportStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == SupportStatus.error) {
            return ErrorRetryView(
              message: state.errorMessage ?? AppStrings.errorGeneric,
              onRetry: () => context.read<SupportCubit>().loadSupportData(),
            );
          }

          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Header
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppStrings.supportCenterTitle,
                          style: AppTextStyles.h1.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          AppStrings.supportCenterSubtitle,
                          style: AppTextStyles.bodyMd.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Search
                    const SearchField(hint: AppStrings.searchHint),
                    const SizedBox(height: 24),
                    // Categories
                    Text(
                      AppStrings.topics,
                      style: AppTextStyles.h3.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                    const SizedBox(height: 12),
                    CategoryGrid(categories: state.categories),
                    const SizedBox(height: 24),
                    // Tickets
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          AppStrings.yourTickets,
                          style: AppTextStyles.h3.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: Text(
                            AppStrings.viewAll,
                            style: AppTextStyles.bodySm.copyWith(
                              color: AppColors.secondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TicketList(tickets: state.tickets),
                    const SizedBox(height: 24),
                    // Contact Support
                    const ContactSupportSection(),
                    const SizedBox(height: 100),
                  ]),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
