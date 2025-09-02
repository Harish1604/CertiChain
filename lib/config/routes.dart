import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/onboarding_screen.dart';
import '../screens/home_screen.dart';
import '../screens/placeholder_screen.dart';
import '../utils/constants.dart';
import '../utils/colors.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppConstants.splashRoute,
    routes: [
      GoRoute(path: AppConstants.splashRoute, builder: (_, __) => const SplashScreen()),
      GoRoute(path: AppConstants.onboardingRoute, builder: (_, __) => const OnboardingScreen()),
      GoRoute(path: AppConstants.homeRoute, builder: (_, __) => const HomeScreen()),
      GoRoute(
        path: AppConstants.uploadRoute,
        builder: (_, __) => const PlaceholderScreen(
          title: 'Upload Certificate',
          description: 'Feature coming soon!',
          icon: Icons.upload,
        ),
      ),
      GoRoute(
        path: AppConstants.verifyRoute,
        builder: (_, __) => const PlaceholderScreen(
          title: 'Verify Certificate',
          description: 'Scan QR codes to verify certificates',
          icon: Icons.qr_code_scanner,
        ),
      ),
      GoRoute(
        path: AppConstants.profileRoute,
        builder: (_, __) => const PlaceholderScreen(
          title: 'User Profile',
          description: 'Manage your account and preferences',
          icon: Icons.person,
        ),
      ),
      GoRoute(
        path: '${AppConstants.certificateDetailRoute}/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return PlaceholderScreen(
            title: 'Certificate Details',
            description: 'Certificate ID: $id',
            icon: Icons.description,
          );
        },
      ),
    ],
    errorBuilder: (_, __) => const PlaceholderScreen(
      title: 'Page Not Found',
      description: 'The requested page could not be found.',
      icon: Icons.error,
    ),
  );
}
