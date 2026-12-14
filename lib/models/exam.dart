class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> rooms;

  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  // [now] is a parameter so the check can be tested with fixed dates.
  bool isPastAt(DateTime now) => dateTime.isBefore(now);

  bool get isPast => isPastAt(DateTime.now());
}
