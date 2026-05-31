import 'package:faith_path/data/models/journal_model.dart';
import 'package:faith_path/data/models/prayer_request_model.dart';
import 'package:faith_path/data/models/reminder_model.dart';
import 'package:faith_path/data/sample_data/sample_prayer_requests.dart';

/// Central local state for the app session. Easy to replace with a backend later.
class AppState {
  AppState._();
  static final AppState instance = AppState._();

  String? fullName;
  String? email;
  bool isLoggedIn = false;
  bool hasCompletedOnboarding = false;
  int prayerStreak = 7;

  final List<JournalEntry> journals = [];
  List<PrayerRequest> prayerRequests =
      List.from(SamplePrayerRequests.requests);
  final List<Reminder> reminders = [];

  /// Confession checklist — session only, not persisted.
  final Map<String, bool> confessionChecklist = {};

  void login({required String name, required String userEmail}) {
    fullName = name;
    email = userEmail;
    isLoggedIn = true;
  }

  void logout() {
    fullName = null;
    email = null;
    isLoggedIn = false;
    confessionChecklist.clear();
  }

  void addJournal(JournalEntry entry) {
    journals.insert(0, entry);
  }

  void removeJournal(String id) {
    journals.removeWhere((e) => e.id == id);
  }

  void addPrayerRequest(PrayerRequest request) {
    prayerRequests.insert(0, request);
  }

  void incrementPrayerCount(String id) {
    final index = prayerRequests.indexWhere((r) => r.id == id);
    if (index != -1) {
      final item = prayerRequests[index];
      prayerRequests[index] = item.copyWith(prayerCount: item.prayerCount + 1);
    }
  }

  void addReminder(Reminder reminder) {
    reminders.add(reminder);
  }

  void removeReminder(String id) {
    reminders.removeWhere((r) => r.id == id);
  }

  String get displayName => fullName ?? 'Friend';
}
