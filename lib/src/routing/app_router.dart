import 'package:duri/src/features/auth/presentation/screens/login_screen.dart';
import 'package:duri/src/features/auth/presentation/screens/signup_screen.dart';
import 'package:duri/src/features/dashboard/presentation/screens/dashboard_page.dart';
import 'package:duri/src/features/home/presentation/screens/home_page.dart';
import 'package:duri/src/routing/app_routes.dart';
import 'package:duri/src/routing/global_navigator.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: AppRoutes.home,
  routes: <RouteBase>[
    GoRoute(
      path: AppRoutes.home,
      name: 'home',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: AppRoutes.dashboard,
      name: 'dashboard',
      builder: (context, state) => const DashboardPage(),
    ),
    GoRoute(
      path: AppRoutes.onboarding,
      name: 'onboarding',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppRoutes.login,
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppRoutes.signup,
      name: 'signup',
      builder: (context, state) => const SignUpScreen(),
    ),
  ],
);
