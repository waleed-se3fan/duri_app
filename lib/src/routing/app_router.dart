import 'package:go_router/go_router.dart';
import 'package:duri/src/routing/global_navigator.dart';
import 'package:duri/src/routing/app_routes.dart';

import 'package:duri/src/features/home/presentation/screens/home_page.dart';

final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: AppRoutes.home,
  routes: <RouteBase>[
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      builder: (context, state) => const HomePage(),
    ),
  ],
);
