import 'package:flutter/material.dart';
import 'package:faith_path/core/constants/app_colors.dart';
import 'package:faith_path/core/routes/app_routes.dart';
import 'package:faith_path/core/services/app_state.dart';
import 'package:faith_path/screens/prayer_requests/prayer_request_screen.dart';
import 'package:faith_path/screens/reminders/reminders_screen.dart';
import 'package:faith_path/screens/saints/saint_of_the_day_screen.dart';
import 'package:faith_path/widgets/faith_card.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 48,
              backgroundColor: AppColors.lightBeige,
              child: Text(
                state.displayName.isNotEmpty ? state.displayName[0].toUpperCase() : 'F',
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(state.displayName, style: Theme.of(context).textTheme.headlineSmall),
            Text(state.email ?? '', style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Faith Journey', style: Theme.of(context).textTheme.titleMedium),
                    const SizedBox(height: 12),
                    _StatRow(
                      icon: Icons.local_fire_department,
                      label: 'Prayer Streak',
                      value: '${state.prayerStreak} days',
                    ),
                    _StatRow(
                      icon: Icons.book,
                      label: 'Journal Entries',
                      value: '${state.journals.length}',
                    ),
                    _StatRow(
                      icon: Icons.favorite,
                      label: 'Prayer Requests',
                      value: '${state.prayerRequests.length}',
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            FaithCard(
              icon: Icons.settings,
              title: 'App Settings',
              subtitle: 'Reminders and preferences',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RemindersScreen()),
              ),
            ),
            FaithCard(
              icon: Icons.people,
              title: 'Saints',
              subtitle: 'Learn from holy examples',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SaintOfTheDayScreen()),
              ),
            ),
            FaithCard(
              icon: Icons.favorite_border,
              title: 'Prayer Requests',
              subtitle: 'View and share intentions',
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PrayerRequestScreen()),
              ),
            ),
            FaithCard(
              icon: Icons.info_outline,
              title: 'About FaithPath',
              subtitle: 'Learn more about this app',
              onTap: () => Navigator.pushNamed(context, AppRoutes.about),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  AppState.instance.logout();
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    AppRoutes.login,
                    (_) => false,
                  );
                },
                icon: const Icon(Icons.logout, color: AppColors.error),
                label: const Text('Logout', style: TextStyle(color: AppColors.error)),
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.error),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _StatRow({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: AppColors.accent, size: 22),
          const SizedBox(width: 12),
          Expanded(child: Text(label)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}
