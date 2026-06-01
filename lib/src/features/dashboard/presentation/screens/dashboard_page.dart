import 'package:duri/src/features/auth/presentation/bloc/session_bloc.dart';
import 'package:duri/src/features/dashboard/presentation/bloc/dashboard_bloc.dart';
import 'package:duri/src/imports/imports.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    context.read<DashboardBloc>().add(const LoadDashboardStats());
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;
    final textTheme = context.textTheme;
    final sessionState = context.watch<SessionBloc>().state;
    final user = sessionState.user;

    final textDirection = context.locale.languageCode == 'ar'
        ? TextDirection.rtl
        : TextDirection.ltr;

    return Directionality(
      textDirection: textDirection,
      child: Scaffold(
        backgroundColor: colorScheme.surface,
        appBar: AppBar(
          title: Text('Dashboard'.tr()),
          actions: [
            IconButton(
              icon: const Icon(Icons.logout_rounded),
              onPressed: () {
                context.read<SessionBloc>().add(
                      const SessionLogoutRequested(),
                    );
              },
            ),
          ],
        ),
        body: SafeArea(
          child: BlocBuilder<DashboardBloc, DashboardState>(
            builder: (context, state) {
              if (state is DashboardLoading) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              } else if (state is DashboardError) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.error_outline,
                        size: 48.sp,
                        color: colorScheme.error,
                      ),
                      SizedBox(height: AppSpacing.md),
                      Text(
                        state.message,
                        style: textTheme.bodyMedium,
                      ),
                    ],
                  ),
                );
              } else if (state is DashboardLoaded) {
                return SingleChildScrollView(
                  padding: EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // User Info Card
                      Card(
                        child: Padding(
                          padding: EdgeInsets.all(AppSpacing.lg),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 32.r,
                                backgroundColor:
                                    colorScheme.primary.withValues(alpha: 0.1),
                                child: Icon(
                                  Icons.person_rounded,
                                  size: 32.sp,
                                  color: colorScheme.primary,
                                ),
                              ),
                              SizedBox(width: AppSpacing.lg),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Welcome'.tr(),
                                      style: textTheme.bodySmall?.copyWith(
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                    ),
                                    Text(
                                      user?.name ?? user?.email ?? 'User',
                                      style: textTheme.titleLarge?.copyWith(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: AppSpacing.xl),

                      // Stats Cards
                      Text(
                        'Statistics'.tr(),
                        style: textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: AppSpacing.lg),

                      Row(
                        children: [
                          Expanded(
                            child: _StatCard(
                              title: 'Total Users'.tr(),
                              value: state.stats.totalUsers.toString(),
                              icon: Icons.people_rounded,
                              color: colorScheme.primary,
                            ),
                          ),
                          SizedBox(width: AppSpacing.md),
                          Expanded(
                            child: _StatCard(
                              title: 'Active Sessions'.tr(),
                              value: state.stats.activeSessions.toString(),
                              icon: Icons.timer_rounded,
                              color: colorScheme.secondary,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: AppSpacing.md),
                      _StatCard(
                        title: 'Revenue'.tr(),
                        value: '\$${state.stats.revenue.toStringAsFixed(2)}',
                        icon: Icons.attach_money_rounded,
                        color: colorScheme.tertiary,
                      ),
                    ],
                  ),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colors;
    final textTheme = context.textTheme;

    return Card(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
              icon,
              color: color,
              size: 32.sp,
            ),
            SizedBox(height: AppSpacing.sm),
            Text(
              title,
              style: textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              value,
              style: textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
