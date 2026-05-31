class RosaryDecade {
  final String title;
  final String reflection;

  const RosaryDecade({required this.title, required this.reflection});
}

class RosaryMystery {
  final String id;
  final String name;
  final String dayPrayed;
  final List<RosaryDecade> decades;

  const RosaryMystery({
    required this.id,
    required this.name,
    required this.dayPrayed,
    required this.decades,
  });
}
