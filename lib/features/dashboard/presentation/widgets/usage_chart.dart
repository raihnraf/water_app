import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:water_app/core/constants/app_colors.dart';
import 'package:water_app/core/constants/app_strings.dart';
import 'package:water_app/core/constants/app_text_styles.dart';
import 'package:water_app/core/utils/helpers.dart';
import 'package:water_app/features/dashboard/domain/entities/usage_data.dart';

class UsageChart extends StatelessWidget {
  final List<UsageData> data;

  const UsageChart({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) return const SizedBox.shrink();

    final maxUsage = data.map((e) => e.usage).reduce((a, b) => a > b ? a : b);
    final isMonthly = data.length <= 6;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppStrings.consumptionTrends,
                    style: AppTextStyles.h3.copyWith(
                      color: AppColors.onSurface,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    isMonthly
                        ? AppStrings.consumptionTrendsSubtitle
                        : AppStrings.dailyUsageSubtitle,
                    style: AppTextStyles.bodySm.copyWith(fontSize: 12),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.secondary,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    AppStrings.usage,
                    style: AppTextStyles.bodySm.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 240,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceEvenly,
                  maxY: maxUsage * 1.2,
                  minY: 0,
                  barTouchData: BarTouchData(
                    enabled: true,
                    touchTooltipData: BarTouchTooltipData(
                      tooltipPadding: const EdgeInsets.all(10),
                      tooltipMargin: 6,
                      tooltipRoundedRadius: 10,
                      getTooltipColor: (_) => AppColors.primary,
                      getTooltipItem: (group, groupIndex, rod, rodIndex) {
                        return BarTooltipItem(
                          '${data[groupIndex].usage.toStringAsFixed(1)} m³',
                          const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                            fontSize: 12,
                          ),
                        );
                      },
                    ),
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 30,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          if (index < 0 || index >= data.length) {
                            return const SizedBox.shrink();
                          }
                          final isLast = index == data.length - 1;
                          return Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: Text(
                              isMonthly
                                  ? Helpers.formatShortMonth(data[index].date)
                                  : Helpers.formatShortDate(data[index].date),
                              style: AppTextStyles.labelCaps.copyWith(
                                color: isLast
                                    ? AppColors.primary
                                    : AppColors.onSurfaceVariant,
                                fontWeight: isLast ? FontWeight.w700 : FontWeight.w500,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    leftTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    topTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: const AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                  ),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: maxUsage / 3,
                    getDrawingHorizontalLine: (value) {
                      return FlLine(
                        color: AppColors.outlineVariant.withOpacity(0.12),
                        strokeWidth: 1,
                        dashArray: [4, 4],
                      );
                    },
                  ),
                  borderData: FlBorderData(
                    show: true,
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.outlineVariant.withOpacity(0.15),
                      ),
                    ),
                  ),
                  barGroups: data.asMap().entries.map((entry) {
                    final isLast = entry.key == data.length - 1;
                    return BarChartGroupData(
                      x: entry.key,
                      barRods: [
                        BarChartRodData(
                          toY: entry.value.usage,
                          color: isLast
                              ? AppColors.secondary
                              : AppColors.primary,
                          width: isMonthly ? 32 : 18,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(8),
                          ),
                          backDrawRodData: BackgroundBarChartRodData(
                            show: true,
                            toY: maxUsage * 1.2,
                            color: Colors.transparent,
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
              Positioned.fill(
                child: _BarValueLabels(data: data, maxUsage: maxUsage),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BarValueLabels extends StatelessWidget {
  final List<UsageData> data;
  final double maxUsage;

  const _BarValueLabels({required this.data, required this.maxUsage});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final chartHeight = constraints.maxHeight;
        return Stack(
          children: data.asMap().entries.map((entry) {
            final index = entry.key;
            final value = entry.value.usage;
            final ratio = value / (maxUsage * 1.2);
            final top = chartHeight * (1 - ratio) - 20;
            final left = (constraints.maxWidth / data.length) * index +
                (constraints.maxWidth / data.length) / 2;
            return Positioned(
              top: top,
              left: left - 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: index == data.length - 1
                      ? AppColors.secondary.withOpacity(0.9)
                      : AppColors.primary.withOpacity(0.85),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  value.toStringAsFixed(1),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
