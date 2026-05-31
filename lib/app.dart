import 'package:flutter/material.dart';
import 'package:faith_path/core/constants/app_strings.dart';
import 'package:faith_path/core/routes/app_routes.dart';
import 'package:faith_path/core/theme/app_theme.dart';
import 'package:faith_path/screens/auth/login_screen.dart';
import 'package:faith_path/screens/auth/register_screen.dart';
import 'package:faith_path/screens/confession/confession_guide_screen.dart';
import 'package:faith_path/screens/journal/add_journal_screen.dart';
import 'package:faith_path/screens/journal/journal_detail_screen.dart';
import 'package:faith_path/data/models/journal_model.dart';
import 'package:faith_path/screens/main/main_navigation_screen.dart';
import 'package:faith_path/screens/onboarding/onboarding_screen.dart';
import 'package:faith_path/screens/prayer_requests/add_prayer_request_screen.dart';
import 'package:faith_path/screens/prayers/prayer_detail_screen.dart';
import 'package:faith_path/screens/profile/about_screen.dart';
import 'package:faith_path/screens/reminders/add_reminder_screen.dart';
import 'package:faith_path/screens/rosary/rosary_detail_screen.dart';
import 'package:faith_path/screens/saints/saint_detail_screen.dart';
import 'package:faith_path/screens/splash/splash_screen.dart';

class FaithPathApp extends StatelessWidget {
  const FaithPathApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case AppRoutes.splash:
            return _fadeRoute(const SplashScreen(), settings);
          case AppRoutes.onboarding:
            return _fadeRoute(const OnboardingScreen(), settings);
          case AppRoutes.login:
            return _slideRoute(const LoginScreen(), settings);
          case AppRoutes.register:
            return _slideRoute(const RegisterScreen(), settings);
          case AppRoutes.main:
            return _fadeRoute(const MainNavigationScreen(), settings);
          case AppRoutes.prayerDetail:
            return _slideRoute(const PrayerDetailScreen(), settings);
          case AppRoutes.rosaryDetail:
            return _slideRoute(const RosaryDetailScreen(), settings);
          case AppRoutes.confession:
            return _slideRoute(const ConfessionGuideScreen(), settings);
          case AppRoutes.saintDetail:
            return _slideRoute(const SaintDetailScreen(), settings);
          case AppRoutes.addPrayerRequest:
            return _slideRoute(const AddPrayerRequestScreen(), settings);
          case AppRoutes.addJournal:
            return _slideRoute(const AddJournalScreen(), settings);
          case AppRoutes.journalDetail:
            final entry = settings.arguments as JournalEntry;
            return _slideRoute(JournalDetailScreen(entry: entry), settings);
          case AppRoutes.addReminder:
            return _slideRoute(const AddReminderScreen(), settings);
          case AppRoutes.about:
            return _slideRoute(const AboutScreen(), settings);
          default:
            return _fadeRoute(const SplashScreen(), settings);
        }
      },
    );
  }

  PageRouteBuilder<dynamic> _fadeRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        return FadeTransition(opacity: animation, child: child);
      },
      transitionDuration: const Duration(milliseconds: 400),
    );
  }

  PageRouteBuilder<dynamic> _slideRoute(Widget page, RouteSettings settings) {
    return PageRouteBuilder(
      settings: settings,
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        final tween = Tween(begin: begin, end: end)
            .chain(CurveTween(curve: Curves.easeInOut));
        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 350),
    );
  }
}
