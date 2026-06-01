import 'package:duri/src/features/dashboard/domain/entities/dashboard_stats.dart';
import 'package:duri/src/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc(this.repository) : super(const DashboardInitial()) {
    on<LoadDashboardStats>(_onLoadDashboardStats);
  }

  final DashboardRepository repository;

  Future<void> _onLoadDashboardStats(
    LoadDashboardStats event,
    Emitter<DashboardState> emit,
  ) async {
    emit(const DashboardLoading());
    final result = await repository.getDashboardStats();
    result.fold(
      (failure) => emit(DashboardError(failure.message)),
      (stats) => emit(DashboardLoaded(stats)),
    );
  }
}
