import 'package:flutter/material.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/booking/presentation/pages/booking_page.dart';
import '../../features/dashboard/presentation/pages/dashboard_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';
import '../../features/public_transport/presentation/pages/public_transport_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/trip/presentation/pages/trip_in_progress_page.dart';

class AppRouter {
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String booking = '/booking';
  static const String tripInProgress = '/trip_in_progress';
  static const String bus = '/bus';
  static const String metro = '/metro';

  static final Map<String, WidgetBuilder> routes = {
    splash: (_) => const SplashPage(),
    onboarding: (_) => const OnboardingPage(),
    login: (_) => const LoginPage(),
    dashboard: (_) => const DashboardPage(),
    booking: (_) => const BookingPage(),
    tripInProgress: (_) => const TripInProgressPage(),
    bus: (_) => const BusPage(),
    metro: (_) => const MetroPage(),
  };
}
