import '../models/exam.dart';

// Date and time are written as DateTime(year, month, day, hour, minute).
final List<Exam> allExams = [
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2027, 1, 20, 9, 0),
    rooms: ['Лаб 2', 'Лаб 3'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2026, 11, 24, 12, 0),
    rooms: ['Амфитеатар ФИНКИ'],
  ),
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 13, 10, 0),
    rooms: ['Лаб 138', 'Лаб 215'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2026, 12, 9, 8, 0),
    rooms: ['Лаб 200АБ', 'Лаб 200В'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи',
    dateTime: DateTime(2026, 12, 18, 14, 0),
    rooms: ['Лаб 12', 'Лаб 13'],
  ),
  Exam(
    subjectName: 'Дискретна математика',
    dateTime: DateTime(2026, 11, 17, 9, 0),
    rooms: ['Барака 3.1', 'Барака 3.2'],
  ),
  Exam(
    subjectName: 'Алгоритми и податочни структури',
    dateTime: DateTime(2027, 1, 27, 11, 0),
    rooms: ['Лаб 117', 'Лаб 138'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2026, 12, 2, 13, 0),
    rooms: ['Амфитеатар ФИНКИ'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 1, 20, 13, 0),
    rooms: ['Лаб 215'],
  ),
  Exam(
    subjectName: 'Објектно-ориентирано програмирање',
    dateTime: DateTime(2026, 12, 22, 10, 0),
    rooms: ['Лаб 2', 'Лаб 12', 'Лаб 13'],
  ),
  Exam(
    subjectName: 'Дизајн на интеракција човек-компјутер',
    dateTime: DateTime(2027, 2, 3, 9, 0),
    rooms: ['Лаб 3'],
  ),
  Exam(
    subjectName: 'Електронска и мобилна трговија',
    dateTime: DateTime(2026, 12, 11, 15, 0),
    rooms: ['Лаб 117'],
  ),
];

// Returns a sorted copy; the original list is not changed.
List<Exam> sortExamsChronologically(List<Exam> exams) {
  final sorted = List<Exam>.of(exams);
  sorted.sort((a, b) => a.dateTime.compareTo(b.dateTime));
  return sorted;
}
