import 'package:flutter/material.dart';
import 'package:faith_path/core/constants/app_colors.dart';
import 'package:faith_path/core/services/app_state.dart';
import 'package:faith_path/data/sample_data/sample_reminders.dart';
import 'package:faith_path/screens/reminders/add_reminder_screen.dart';
import 'package:faith_path/widgets/empty_state.dart';
import 'package:faith_path/widgets/faith_card.dart';

class RemindersScreen extends StatefulWidget {
  const RemindersScreen({super.key});

  @override
  State<RemindersScreen> createState() => _RemindersScreenState();
}

class _RemindersScreenState extends State<RemindersScreen> {
  List<dynamic> get _allReminders {
    final custom = AppState.instance.reminders;
    if (custom.isEmpty) return SampleReminders.reminders;
    return [...custom, ...SampleReminders.reminders];
  }

  @override
  Widget build(BuildContext context) {
    final reminders = _allReminders;

    return Scaffold(
      appBar: AppBar(title: const Text('Reminders')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddReminderScreen()),
          );
          setState(() {});
        },
        icon: const Icon(Icons.add_alarm),
        label: const Text('Add Reminder'),
      ),
      body: reminders.isEmpty
          ? const EmptyState(
              icon: Icons.alarm,
              title: 'No reminders yet',
              message: 'Create reminders for prayer, Mass, and spiritual habits.',
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
              itemCount: reminders.length,
              itemBuilder: (context, index) {
                final reminder = reminders[index];
                return FaithCard(
                  icon: Icons.alarm,
                  iconColor: AppColors.accent,
                  title: reminder.title,
                  subtitle: '${reminder.type} · ${reminder.time} · ${reminder.repeat}',
                  trailing: AppState.instance.reminders.any((r) => r.id == reminder.id)
                      ? IconButton(
                          icon: const Icon(Icons.delete_outline, color: AppColors.error),
                          onPressed: () {
                            AppState.instance.removeReminder(reminder.id);
                            setState(() {});
                          },
                        )
                      : null,
                );
              },
            ),
    );
  }
}
