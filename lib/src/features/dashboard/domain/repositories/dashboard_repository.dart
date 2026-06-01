import 'package:duri/src/features/dashboard/domain/entities/dashboard_stats.dart';
import 'package:duri/src/utils/utils.dart';

abstract class DashboardRepository {
  FutureEither<DashboardStats> getDashboardStats();
}
