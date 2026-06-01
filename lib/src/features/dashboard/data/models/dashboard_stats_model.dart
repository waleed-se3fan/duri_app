import 'package:duri/src/features/dashboard/domain/entities/dashboard_stats.dart';

class DashboardStatsModel extends DashboardStats {
  const DashboardStatsModel({
    required super.totalUsers,
    required super.activeSessions,
    required super.revenue,
  });

  factory DashboardStatsModel.fromJson(Map<String, dynamic> json) {
    return DashboardStatsModel(
      totalUsers: json['total_users'] as int? ?? 0,
      activeSessions: json['active_sessions'] as int? ?? 0,
      revenue: (json['revenue'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'total_users': totalUsers,
      'active_sessions': activeSessions,
      'revenue': revenue,
    };
  }

  DashboardStats toEntity() {
    return DashboardStats(
      totalUsers: totalUsers,
      activeSessions: activeSessions,
      revenue: revenue,
    );
  }
}
