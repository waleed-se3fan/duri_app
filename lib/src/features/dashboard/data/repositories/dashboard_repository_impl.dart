import 'package:duri/src/features/dashboard/data/datasources/dashboard_remote_datasource.dart';
import 'package:duri/src/features/dashboard/domain/entities/dashboard_stats.dart';
import 'package:duri/src/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:duri/src/utils/utils.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  const DashboardRepositoryImpl(this.remoteDatasource);

  final DashboardRemoteDatasource remoteDatasource;

  @override
  FutureEither<DashboardStats> getDashboardStats() {
    return runTask(() async {
      final model = await remoteDatasource.getDashboardStats();
      return model.toEntity();
    });
  }
}
