import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/auth/screens/splash_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/home/screens/home_screen.dart';
import '../../features/tracking/screens/tracking_screen.dart';
import '../../features/history/screens/history_screen.dart';
import '../../features/admin/screens/admin_screen.dart';
import '../../features/parent/screens/parent_screen.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const SplashScreen(),
        ),
      ),
      GoRoute(
        path: '/login',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const LoginScreen(),
        ),
      ),
      GoRoute(
        path: '/home',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const HomeScreen(),
        ),
      ),
      GoRoute(
        path: '/tracking/:childId',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          TrackingScreen(childId: state.pathParameters['childId']!),
        ),
      ),
      GoRoute(
        path: '/history',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const HistoryScreen(),
        ),
      ),
      GoRoute(
        path: '/admin',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const AdminScreen(),
        ),
      ),
      GoRoute(
        path: '/parent',
        pageBuilder: (context, state) => _buildPageWithTransition(
          context,
          state,
          const ParentScreen(),
        ),
      ),
    ],
  );

  static CustomTransitionPage _buildPageWithTransition(
    BuildContext context,
    GoRouterState state,
    Widget child,
  ) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOut;
        var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
        var offsetAnimation = animation.drive(tween);
        var fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(animation);

        return SlideTransition(
          position: offsetAnimation,
          child: FadeTransition(opacity: fadeAnimation, child: child),
        );
      },
    );
  }
}
