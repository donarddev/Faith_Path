import 'package:faith_path/data/models/prayer_request_model.dart';

class SamplePrayerRequests {
  SamplePrayerRequests._();

  static final List<PrayerRequest> requests = [
    PrayerRequest(
      id: 'pr1',
      title: 'Healing for my grandmother',
      message: 'Please pray for my lola who is recovering from surgery.',
      category: 'Healing',
      prayerCount: 12,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    PrayerRequest(
      id: 'pr2',
      title: 'Guidance for career decision',
      message: 'I am discerning my next steps after graduation. Please pray for clarity.',
      category: 'Guidance',
      isAnonymous: true,
      prayerCount: 8,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    PrayerRequest(
      id: 'pr3',
      title: 'Family unity',
      message: 'Pray that our family may grow in forgiveness and peace.',
      category: 'Family',
      prayerCount: 15,
      createdAt: DateTime.now().subtract(const Duration(hours: 12)),
    ),
    PrayerRequest(
      id: 'pr4',
      title: 'Final exams',
      message: 'Please pray for focus and calm during my exams this week.',
      category: 'Studies',
      prayerCount: 20,
      createdAt: DateTime.now().subtract(const Duration(hours: 6)),
    ),
    PrayerRequest(
      id: 'pr5',
      title: 'Thanksgiving for answered prayer',
      message: 'Thank you for praying. God has blessed our family in a beautiful way.',
      category: 'Thanksgiving',
      prayerCount: 6,
      createdAt: DateTime.now().subtract(const Duration(hours: 3)),
    ),
    PrayerRequest(
      id: 'pr6',
      title: 'Strength in grief',
      message: 'Please pray for comfort as we mourn a loved one.',
      category: 'Personal',
      isAnonymous: true,
      prayerCount: 18,
      createdAt: DateTime.now().subtract(const Duration(hours: 1)),
    ),
  ];
}
