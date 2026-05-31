class PrayerRequest {
  final String id;
  final String title;
  final String message;
  final String category;
  final bool isAnonymous;
  final int prayerCount;
  final DateTime createdAt;

  const PrayerRequest({
    required this.id,
    required this.title,
    required this.message,
    required this.category,
    this.isAnonymous = false,
    this.prayerCount = 0,
    required this.createdAt,
  });

  PrayerRequest copyWith({
    String? id,
    String? title,
    String? message,
    String? category,
    bool? isAnonymous,
    int? prayerCount,
    DateTime? createdAt,
  }) {
    return PrayerRequest(
      id: id ?? this.id,
      title: title ?? this.title,
      message: message ?? this.message,
      category: category ?? this.category,
      isAnonymous: isAnonymous ?? this.isAnonymous,
      prayerCount: prayerCount ?? this.prayerCount,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
