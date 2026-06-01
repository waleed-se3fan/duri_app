import 'package:duri/src/features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'package:duri/src/features/dashboard/data/models/dashboard_stats_model.dart';

class DashboardRemoteDatasourceImpl implements DashboardRemoteDatasource {
  const DashboardRemoteDatasourceImpl();

  @override
  Future<DashboardStatsModel> getDashboardStats() async {
    // TODO: Replace with actual API call
    // final response = await dio.get('/dashboard/stats');
    // return DashboardStatsModel.fromJson(response.data);

    // Mock data for now
    return const DashboardStatsModel(
      totalUsers: 1250,
      activeSessions: 342,
      revenue: 15420.50,
    );
  }
}
