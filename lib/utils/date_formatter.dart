// Formatting of dates and times in Macedonian.

const List<String> _weekdays = [
  'понеделник',
  'вторник',
  'среда',
  'четврток',
  'петок',
  'сабота',
  'недела',
];

const List<String> _months = [
  'јануари',
  'февруари',
  'март',
  'април',
  'мај',
  'јуни',
  'јули',
  'август',
  'септември',
  'октомври',
  'ноември',
  'декември',
];

String _twoDigits(int number) => number.toString().padLeft(2, '0');

// 20.01.2027
String formatDate(DateTime date) {
  return '${_twoDigits(date.day)}.${_twoDigits(date.month)}.${date.year}';
}

// 09:00
String formatTime(DateTime date) {
  return '${_twoDigits(date.hour)}:${_twoDigits(date.minute)}';
}

// среда, 20 јануари 2027
String formatFullDate(DateTime date) {
  // DateTime.weekday is 1-7 and month is 1-12, list indexes start at 0.
  final weekday = _weekdays[date.weekday - 1];
  final month = _months[date.month - 1];
  return '$weekday, ${date.day} $month ${date.year}';
}

// Returns "X дена, Y часа". abs() makes it work for past exams too.
String formatDaysAndHours(Duration difference) {
  final positive = difference.abs();
  final days = positive.inDays;
  final hours = positive.inHours % 24;
  return '$days дена, $hours часа';
}
