import 'package:hello_vibe/features/dashboard/domain/entities/usage_data.dart';

class UsageDataModel extends UsageData {
  const UsageDataModel({
    required super.date,
    required super.usage,
    required super.cost,
  });

  factory UsageDataModel.fromJson(Map<String, dynamic> json) {
    return UsageDataModel(
      date: DateTime.parse(json['date'] as String),
      usage: (json['usage'] as num).toDouble(),
      cost: (json['cost'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'date': date.toIso8601String(),
      'usage': usage,
      'cost': cost,
    };
  }
}
