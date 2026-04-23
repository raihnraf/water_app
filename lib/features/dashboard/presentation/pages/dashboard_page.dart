import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hello_vibe/core/constants/app_colors.dart';
import 'package:hello_vibe/core/constants/app_strings.dart';
import 'package:hello_vibe/core/constants/app_text_styles.dart';
import 'package:hello_vibe/core/utils/helpers.dart';
import 'package:hello_vibe/core/widgets/loading_indicator.dart';
import 'package:hello_vibe/features/dashboard/presentation/bloc/dashboard_cubit.dart';
import 'package:hello_vibe/features/dashboard/presentation/bloc/dashboard_state.dart';
import 'package:hello_vibe/features/dashboard/presentation/widgets/filter_chips.dart';
import 'package:hello_vibe/features/dashboard/domain/entities/usage_data.dart';
import 'package:hello_vibe/features/dashboard/presentation/widgets/usage_chart.dart';
import 'package:hello_vibe/injection_container.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<DashboardCubit>()..loadData(),
      child: const _DashboardView(),
    );
  }
}

class _DashboardView extends StatelessWidget {
  const _DashboardView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: true,
            backgroundColor: AppColors.surface.withOpacity(0.9),
            surfaceTintColor: Colors.transparent,
            title: Text(
              AppStrings.appName,
              style: AppTextStyles.h3.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
            centerTitle: true,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.outlineVariant.withOpacity(0.3),
                  ),
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://i.pravatar.cc/150?img=5',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(
                      Icons.person,
                      color: AppColors.outline,
                    ),
                  ),
                ),
              ),
            ),
            leadingWidth: 56,
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                color: AppColors.primary,
                onPressed: () {},
              ),
            ],
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                // Header Section
                _buildHeaderSection(),
                const SizedBox(height: 16),
                BlocBuilder<DashboardCubit, DashboardState>(
                  builder: (context, state) {
                    if (state.isLoading) {
                      return const SizedBox(
                        height: 400,
                        child: LoadingIndicator(),
                      );
                    }
                    if (state.errorMessage != null) {
                      return Center(
                        child: Text(
                          state.errorMessage!,
                          style: AppTextStyles.bodyMd,
                        ),
                      );
                    }
                    return Column(
                      children: [
                        // Stats Row
                        _StatsRow(data: state.data),
                        const SizedBox(height: 16),
                        // Chart Card
                        _ChartCard(data: state.data),
                        const SizedBox(height: 16),
                        // Insights Card
                        _InsightsCard(),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 60),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Align(
          alignment: Alignment.centerRight,
          child: FilterChips(),
        ),
        const SizedBox(height: 12),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.primary,
                AppColors.primaryContainer,
              ],
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withOpacity(0.25),
                blurRadius: 20,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.onPrimary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.water_drop,
                      size: 14,
                      color: AppColors.onPrimary.withOpacity(0.9),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      AppStrings.dashboardTitle,
                      style: AppTextStyles.labelCaps.copyWith(
                        color: AppColors.onPrimary.withOpacity(0.9),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                AppStrings.dashboardSubtitle,
                style: AppTextStyles.bodyMd.copyWith(
                  color: AppColors.onPrimary.withOpacity(0.9),
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _StatsRow extends StatelessWidget {
  final List<UsageData> data;

  const _StatsRow({required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink();

    final totalUsage = data.fold<double>(0, (sum, item) => sum + item.usage);
    final totalCost = data.fold<double>(0, (sum, item) => sum + item.cost);
    final isUp = data.last.usage > data.first.usage;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: _CurrentUsageCard(totalUsage: totalUsage, isUp: isUp),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _EstimatedBillCard(totalCost: totalCost),
        ),
      ],
    );
  }
}

class _ChartCard extends StatelessWidget {
  final List<UsageData> data;

  const _ChartCard({required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppColors.outlineVariant.withOpacity(0.15),
        ),
      ),
      child: UsageChart(data: data),
    );
  }
}

class _CurrentUsageCard extends StatelessWidget {
  final double totalUsage;
  final bool isUp;

  const _CurrentUsageCard({
    required this.totalUsage,
    required this.isUp,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.outlineVariant.withOpacity(0.15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.primaryFixed.withOpacity(0.5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.water_drop,
              color: AppColors.primary,
              size: 18,
            ),
          ),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              Helpers.formatNumber(totalUsage),
              style: AppTextStyles.h2.copyWith(
                color: AppColors.primary,
                fontSize: 22,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            AppStrings.cubicMeter,
            style: AppTextStyles.bodySm.copyWith(
              color: AppColors.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Icon(
                isUp ? Icons.trending_up : Icons.trending_down,
                size: 14,
                color: isUp ? AppColors.error : AppColors.secondary,
              ),
              const SizedBox(width: 4),
              Text(
                '${isUp ? '+' : '-'}12%',
                style: AppTextStyles.bodySm.copyWith(
                  color: isUp ? AppColors.error : AppColors.secondary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EstimatedBillCard extends StatelessWidget {
  final double totalCost;

  const _EstimatedBillCard({required this.totalCost});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.secondary,
            Color(0xFF004f51),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.onSecondary.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.receipt_long,
              color: AppColors.onSecondary,
              size: 18,
            ),
          ),
          const SizedBox(height: 10),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              Helpers.formatCurrency(totalCost),
              style: AppTextStyles.h2.copyWith(
                color: AppColors.onSecondary,
                fontSize: 20,
              ),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            '/bln',
            style: AppTextStyles.bodySm.copyWith(
              color: AppColors.onSecondary.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            AppStrings.estimatedBill,
            style: AppTextStyles.bodySm.copyWith(
              color: AppColors.onSecondary.withOpacity(0.85),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _InsightsCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.outlineVariant.withOpacity(0.12),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.primaryFixed.withOpacity(0.4),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(
              Icons.lightbulb,
              color: AppColors.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppStrings.efficiencyTip,
                  style: AppTextStyles.h3.copyWith(
                    color: AppColors.onSurface,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  AppStrings.efficiencyTipMessage,
                  style: AppTextStyles.bodySm.copyWith(
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
