import '../../domain/entities/business.dart';

class BusinessModel extends Business {
  const BusinessModel({
    required super.id,
    required super.name,
    required super.industry,
    required super.employeeCount,
    required super.monthlyRevenueUsd,
    required super.status,
    required super.foundedDate,
    required super.location,
    required super.description,
    super.logoUrl,
  });

  factory BusinessModel.fromJson(Map<String, dynamic> json) => BusinessModel(
    id: json['id'] as String,
    name: json['name'] as String,
    logoUrl: json['logo_url'] as String?,
    industry: json['industry'] as String,
    employeeCount: json['employee_count'] as int,
    monthlyRevenueUsd: (json['monthly_revenue_usd'] as num).toDouble(),
    status: _statusFromString(json['status'] as String),
    foundedDate: DateTime.parse(json['founded_date'] as String),
    location: json['location'] as String,
    description: json['description'] as String,
  );

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'logo_url': logoUrl,
    'industry': industry,
    'employee_count': employeeCount,
    'monthly_revenue_usd': monthlyRevenueUsd,
    'status': status.name,
    'founded_date': foundedDate.toIso8601String(),
    'location': location,
    'description': description,
  };

  static BusinessStatus _statusFromString(String value) => BusinessStatus.values
      .firstWhere((s) => s.name == value, orElse: () => BusinessStatus.pending);
}
