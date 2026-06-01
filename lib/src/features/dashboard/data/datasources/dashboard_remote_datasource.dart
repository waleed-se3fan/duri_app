import 'package:duri/src/features/dashboard/data/models/dashboard_stats_model.dart';

abstract class DashboardRemoteDatasource {
  Future<DashboardStatsModel> getDashboardStats();
}
