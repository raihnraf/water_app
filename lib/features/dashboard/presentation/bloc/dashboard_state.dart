import 'package:equatable/equatable.dart';
import 'package:hello_vibe/features/dashboard/domain/entities/usage_data.dart';

enum FilterType { weekly, monthly }

class DashboardState extends Equatable {
  final FilterType filter;
  final List<UsageData> data;
  final bool isLoading;
  final String? errorMessage;

  const DashboardState({
    this.filter = FilterType.weekly,
    this.data = const [],
    this.isLoading = false,
    this.errorMessage,
  });

  DashboardState copyWith({
    FilterType? filter,
    List<UsageData>? data,
    bool? isLoading,
    String? errorMessage,
  }) {
    return DashboardState(
      filter: filter ?? this.filter,
      data: data ?? this.data,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [filter, data, isLoading, errorMessage];
}
