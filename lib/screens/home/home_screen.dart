import 'package:flutter/material.dart';
import 'package:faith_path/core/constants/app_colors.dart';
import 'package:faith_path/core/routes/app_routes.dart';
import 'package:faith_path/core/services/app_state.dart';
import 'package:faith_path/data/sample_data/sample_bible_verses.dart';
import 'package:faith_path/data/sample_data/sample_reminders.dart';
import 'package:faith_path/data/sample_data/sample_saints.dart';
import 'package:faith_path/data/models/bible_verse_model.dart';
import 'package:faith_path/screens/journal/add_journal_screen.dart';
import 'package:faith_path/screens/prayers/prayers_screen.dart';
import 'package:faith_path/screens/prayer_requests/prayer_request_screen.dart';
import 'package:faith_path/screens/reminders/reminders_screen.dart';
import 'package:faith_path/screens/rosary/rosary_screen.dart';
import 'package:faith_path/screens/saints/saint_of_the_day_screen.dart';
import 'package:faith_path/widgets/bible_verse_card.dart';
import 'package:faith_path/widgets/faith_card.dart';
import 'package:faith_path/widgets/saint_card.dart';
import 'package:faith_path/widgets/section_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final state = AppState.instance;
    final dailyVerse = SampleBibleVerses.dailyVerse;
    final saint = SampleSaints.saintOfTheDay;
    final prayerPreview = state.prayerRequests.isNotEmpty
        ? state.prayerRequests.first
        : null;
    final reminders = state.reminders.isNotEmpty
        ? state.reminders
        : SampleReminders.reminders;
    final nextReminder = reminders.first;

    return Scaffold(
      appBar: AppBar(
        title: const Text('FaithPath'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const RemindersScreen()),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          setState(() {});
          await Future.delayed(const Duration(milliseconds: 400));
        },
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Peace be with you, ${state.displayName}',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                'May your day be filled with grace.',
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textSecondary,
                    ),
              ),
              const SizedBox(height: 24),
              BibleVerseCard(verse: dailyVerse, showFull: true),
              const SizedBox(height: 16),
              _ReflectionCard(verse: dailyVerse),
              const SizedBox(height: 24),
              const SectionHeader(title: 'Quick Actions'),
              _QuickActionsGrid(
                onPray: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PrayersScreen()),
                ),
                onRosary: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RosaryScreen()),
                ),
                onConfession: () => Navigator.pushNamed(context, AppRoutes.confession),
                onJournal: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddJournalScreen()),
                ),
              ),
              const SizedBox(height: 24),
              SectionHeader(
                title: 'Saint of the Day',
                actionLabel: 'See All',
                onAction: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SaintOfTheDayScreen()),
                ),
              ),
              SaintCard(
                saint: saint,
                compact: true,
                onTap: () => Navigator.pushNamed(
                  context,
                  AppRoutes.saintDetail,
                  arguments: saint,
                ),
              ),
              const SizedBox(height: 16),
              SectionHeader(
                title: 'Prayer Requests',
                actionLabel: 'View All',
                onAction: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PrayerRequestScreen()),
                ),
              ),
              if (prayerPreview != null)
                FaithCard(
                  icon: Icons.favorite,
                  iconColor: AppColors.softGreen,
                  title: prayerPreview.title,
                  subtitle: prayerPreview.message,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const PrayerRequestScreen()),
                  ),
                  trailing: Chip(
                    label: Text('${prayerPreview.prayerCount} prayers'),
                    backgroundColor: AppColors.softGreen.withValues(alpha: 0.15),
                    labelStyle: const TextStyle(fontSize: 11, color: AppColors.softGreen),
                    padding: EdgeInsets.zero,
                  ),
                ),
              const SizedBox(height: 16),
              SectionHeader(
                title: 'Upcoming Reminder',
                actionLabel: 'Manage',
                onAction: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RemindersScreen()),
                ),
              ),
              FaithCard(
                icon: Icons.alarm,
                iconColor: AppColors.accent,
                title: nextReminder.title,
                subtitle: '${nextReminder.type} · ${nextReminder.time} · ${nextReminder.repeat}',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const RemindersScreen()),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _ReflectionCard extends StatelessWidget {
  final BibleVerse verse;

  const _ReflectionCard({required this.verse});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.auto_awesome, color: AppColors.accent, size: 20),
                const SizedBox(width: 8),
                Text('Daily Reflection', style: Theme.of(context).textTheme.labelLarge),
              ],
            ),
            const SizedBox(height: 10),
            Text(verse.reflection, style: Theme.of(context).textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}

class _QuickActionsGrid extends StatelessWidget {
  final VoidCallback onPray;
  final VoidCallback onRosary;
  final VoidCallback onConfession;
  final VoidCallback onJournal;

  const _QuickActionsGrid({
    required this.onPray,
    required this.onRosary,
    required this.onConfession,
    required this.onJournal,
  });

  @override
  Widget build(BuildContext context) {
    final actions = [
      _QuickAction(Icons.church, 'Pray Now', onPray),
      _QuickAction(Icons.radio_button_checked, 'Rosary Guide', onRosary),
      _QuickAction(Icons.volunteer_activism, 'Confession Guide', onConfession),
      _QuickAction(Icons.edit_note, 'Write Journal', onJournal),
    ];

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.4,
      children: actions
          .map(
            (a) => Card(
              child: InkWell(
                onTap: a.onTap,
                borderRadius: BorderRadius.circular(16),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(a.icon, color: AppColors.primary, size: 28),
                      const SizedBox(height: 8),
                      Text(
                        a.label,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          )
          .toList(),
    );
  }
}

class _QuickAction {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  _QuickAction(this.icon, this.label, this.onTap);
}
