import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_exam_schedule/data/exam_data.dart';
import 'package:flutter_exam_schedule/models/exam.dart';
import 'package:flutter_exam_schedule/utils/date_formatter.dart';

void main() {
  group('Exam model', () {
    final exam = Exam(
      subjectName: 'Тест предмет',
      dateTime: DateTime(2027, 1, 20, 9, 0),
      rooms: ['Лаб 2'],
    );

    test('an exam is upcoming before its date and time', () {
      expect(exam.isPastAt(DateTime(2027, 1, 20, 8, 59)), isFalse);
    });

    test('an exam is past after its date and time', () {
      expect(exam.isPastAt(DateTime(2027, 1, 20, 9, 1)), isTrue);
    });
  });

  group('Static exam data', () {
    test('contains at least 10 exams', () {
      expect(allExams.length, greaterThanOrEqualTo(10));
    });

    test('every exam has a subject name and at least one room', () {
      for (final exam in allExams) {
        expect(exam.subjectName.trim(), isNotEmpty);
        expect(exam.rooms, isNotEmpty);
      }
    });

    test('contains both past and upcoming exams (relative to 14.12.2026)', () {
      final referenceDate = DateTime(2026, 12, 14);
      final pastCount = allExams.where((e) => e.isPastAt(referenceDate)).length;
      final upcomingCount = allExams.length - pastCount;
      expect(pastCount, greaterThan(0));
      expect(upcomingCount, greaterThan(0));
    });
  });

  group('Chronological sorting', () {
    test('sorted exams go from the earliest to the latest', () {
      final sorted = sortExamsChronologically(allExams);
      expect(sorted.length, allExams.length);
      for (var i = 0; i < sorted.length - 1; i++) {
        expect(sorted[i].dateTime.isAfter(sorted[i + 1].dateTime), isFalse);
      }
    });

    test('exams on the same day are ordered by time', () {
      final afternoon = Exam(
        subjectName: 'Попладне',
        dateTime: DateTime(2027, 1, 20, 13, 0),
        rooms: ['A'],
      );
      final morning = Exam(
        subjectName: 'Наутро',
        dateTime: DateTime(2027, 1, 20, 9, 0),
        rooms: ['B'],
      );
      final sorted = sortExamsChronologically([afternoon, morning]);
      expect(sorted.first.subjectName, 'Наутро');
      expect(sorted.last.subjectName, 'Попладне');
    });

    test('sorting does not change the original list', () {
      final originalFirst = allExams.first;
      sortExamsChronologically(allExams);
      expect(allExams.first, same(originalFirst));
    });
  });

  group('Date formatting', () {
    test('short date has leading zeros', () {
      expect(formatDate(DateTime(2027, 1, 5)), '05.01.2027');
    });

    test('time has leading zeros', () {
      expect(formatTime(DateTime(2027, 1, 5, 9, 5)), '09:05');
    });

    test('full date contains Macedonian weekday and month', () {
      // 20 January 2027 is a Wednesday.
      expect(formatFullDate(DateTime(2027, 1, 20)), 'среда, 20 јануари 2027');
    });
  });

  group('Countdown "X дена, Y часа"', () {
    test('formats whole days and remaining hours', () {
      const difference = Duration(days: 3, hours: 5, minutes: 40);
      expect(formatDaysAndHours(difference), '3 дена, 5 часа');
    });

    test('more than 24 hours becomes days + hours', () {
      expect(formatDaysAndHours(const Duration(hours: 26)), '1 дена, 2 часа');
    });

    test('remaining time is calculated from two DateTime values', () {
      final examTime = DateTime(2027, 1, 20, 9, 0);
      final now = DateTime(2027, 1, 17, 6, 30);
      expect(formatDaysAndHours(examTime.difference(now)), '3 дена, 2 часа');
    });

    test('negative difference (past exam) is shown as a positive value', () {
      final examTime = DateTime(2026, 12, 9, 8, 0);
      final now = DateTime(2026, 12, 14, 10, 0);
      expect(formatDaysAndHours(examTime.difference(now)), '5 дена, 2 часа');
    });
  });
}
