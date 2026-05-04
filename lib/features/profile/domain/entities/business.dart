import 'package:equatable/equatable.dart';

enum BusinessStatus { active, suspended, pending }

class Business extends Equatable {
  const Business({
    required this.id,
    required this.name,
    required this.industry,
    required this.employeeCount,
    required this.monthlyRevenueUsd,
    required this.status,
    required this.foundedDate,
    required this.location,
    required this.description,
    this.logoUrl,
  });

  final String id;
  final String name;
  final String? logoUrl;
  final String industry;
  final int employeeCount;
  final double monthlyRevenueUsd;
  final BusinessStatus status;
  final DateTime foundedDate;
  final String location;
  final String description;

  @override
  List<Object?> get props => [
    id,
    name,
    logoUrl,
    industry,
    employeeCount,
    monthlyRevenueUsd,
    status,
    foundedDate,
    location,
    description,
  ];
}
