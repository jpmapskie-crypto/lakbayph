import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/ai_chat/ai_chat_screen.dart';
import '../../features/auth/login_screen.dart';
import '../../features/business_detail/business_detail_screen.dart';
import '../../features/cr_finder/cr_finder_screen.dart';
import '../../features/flood/flood_alert_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/map/map_screen.dart';
import '../../features/nearby/nearby_essentials_screen.dart';
import '../../features/notifications/notifications_screen.dart';
import '../../features/offline/offline_screen.dart';
import '../../features/onboarding/onboarding_screen.dart';
import '../../features/premium/premium_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/recommendations/smart_recommendations_screen.dart';
import '../../features/reviews/community_reviews_screen.dart';
import '../../features/route_planner/route_planner_screen.dart';
import '../../features/settings/about_screen.dart';
import '../../features/settings/language_screen.dart';
import '../../features/settings/personal_information_screen.dart';
import '../../features/settings/privacy_data_screen.dart';
import '../../features/settings/security_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/settings/text_size_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/timeline/travel_timeline_screen.dart';
import '../../features/trips/saved_trips_screen.dart';
import '../../shell/main_shell.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(path: '/splash', builder: (_, __) => const SplashScreen()),
      GoRoute(
        path: '/onboarding',
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(path: '/login', builder: (_, __) => const LoginScreen()),
      ShellRoute(
        builder: (context, state, child) => MainShell(child: child),
        routes: [
          GoRoute(path: '/home', builder: (_, __) => const HomeScreen()),
          GoRoute(path: '/map', builder: (_, __) => const MapScreen()),
          GoRoute(path: '/ai', builder: (_, __) => const AiChatScreen()),
          GoRoute(path: '/trips', builder: (_, __) => const SavedTripsScreen()),
          GoRoute(
            path: '/profile',
            builder: (_, __) => const ProfileScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/route-planner',
        builder: (_, __) => const RoutePlannerScreen(),
      ),
      GoRoute(path: '/cr-finder', builder: (_, __) => const CrFinderScreen()),
      GoRoute(
        path: '/nearby',
        builder: (_, __) => const NearbyEssentialsScreen(),
      ),
      GoRoute(
        path: '/reviews',
        builder: (_, __) => const CommunityReviewsScreen(),
      ),
      GoRoute(path: '/offline', builder: (_, __) => const OfflineScreen()),
      GoRoute(
        path: '/notifications',
        builder: (_, __) => const NotificationsScreen(),
      ),
      GoRoute(path: '/settings', builder: (_, __) => const SettingsScreen()),
      GoRoute(
        path: '/settings/personal',
        builder: (_, __) => const PersonalInformationScreen(),
      ),
      GoRoute(
        path: '/settings/privacy',
        builder: (_, __) => const PrivacyDataScreen(),
      ),
      GoRoute(
        path: '/settings/security',
        builder: (_, __) => const SecurityScreen(),
      ),
      GoRoute(
        path: '/settings/text-size',
        builder: (_, __) => const TextSizeScreen(),
      ),
      GoRoute(
        path: '/settings/language',
        builder: (_, __) => const LanguageScreen(),
      ),
      GoRoute(
        path: '/settings/about',
        builder: (_, __) => const AboutScreen(),
      ),
      GoRoute(path: '/flood', builder: (_, __) => const FloodAlertScreen()),
      GoRoute(
        path: '/timeline',
        builder: (_, __) => const TravelTimelineScreen(),
      ),
      GoRoute(
        path: '/recommendations',
        builder: (_, __) => const SmartRecommendationsScreen(),
      ),
      GoRoute(path: '/premium', builder: (_, __) => const PremiumScreen()),
      GoRoute(
        path: '/place/:id',
        builder: (_, state) =>
            BusinessDetailScreen(placeId: state.pathParameters['id']!),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('Page not found: ${state.uri}')),
    ),
  );
}
