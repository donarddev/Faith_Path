class JournalEntry {
  final String id;
  final String title;
  final String reflection;
  final String mood;
  final DateTime createdAt;
  final String? relatedVerse;

  const JournalEntry({
    required this.id,
    required this.title,
    required this.reflection,
    required this.mood,
    required this.createdAt,
    this.relatedVerse,
  });
}
