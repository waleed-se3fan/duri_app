/// Dashboard statistics entity
class DashboardStats {
  const DashboardStats({
    required this.totalUsers,
    required this.activeSessions,
    required this.revenue,
  });

  final int totalUsers;
  final int activeSessions;
  final double revenue;
}
