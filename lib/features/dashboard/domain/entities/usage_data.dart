import 'package:equatable/equatable.dart';

class UsageData extends Equatable {
  final DateTime date;
  final double usage;
  final double cost;

  const UsageData({
    required this.date,
    required this.usage,
    required this.cost,
  });

  @override
  List<Object?> get props => [date, usage, cost];
}
