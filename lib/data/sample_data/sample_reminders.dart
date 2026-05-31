import 'package:faith_path/data/models/reminder_model.dart';

class SampleReminders {
  SampleReminders._();

  static const List<Reminder> reminders = [
    Reminder(
      id: 'r1',
      title: 'Morning Offering',
      type: 'Morning Prayer',
      time: '6:30 AM',
      repeat: 'Daily',
    ),
    Reminder(
      id: 'r2',
      title: 'Evening Prayer',
      type: 'Evening Prayer',
      time: '8:00 PM',
      repeat: 'Daily',
    ),
    Reminder(
      id: 'r3',
      title: 'Sunday Mass',
      type: 'Sunday Mass',
      time: '8:00 AM',
      repeat: 'Weekly',
    ),
    Reminder(
      id: 'r4',
      title: 'Rosary',
      type: 'Rosary',
      time: '7:00 PM',
      repeat: 'Daily',
    ),
  ];

  static const List<String> reminderTypes = [
    'Morning Prayer',
    'Evening Prayer',
    'Sunday Mass',
    'Confession',
    'Rosary',
    'Bible Reading',
  ];

  static const List<String> repeatOptions = [
    'Once',
    'Daily',
    'Weekly',
  ];
}
