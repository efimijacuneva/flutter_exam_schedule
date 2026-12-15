import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_exam_schedule/data/exam_data.dart';
import 'package:flutter_exam_schedule/main.dart';
import 'package:flutter_exam_schedule/models/exam.dart';
import 'package:flutter_exam_schedule/screens/exam_details_screen.dart';
import 'package:flutter_exam_schedule/utils/date_formatter.dart';
import 'package:flutter_exam_schedule/widgets/exam_card.dart';

void main() {
  group('Exam list screen', () {
    testWidgets('shows the title with the index number', (tester) async {
      await tester.pumpWidget(const ExamScheduleApp());

      expect(find.text('Распоред за испити - $studentIndex'), findsOneWidget);
    });

    testWidgets('badge shows the real number of exams', (tester) async {
      await tester.pumpWidget(const ExamScheduleApp());

      expect(find.text('Вкупно испити: ${allExams.length}'), findsOneWidget);
    });

    testWidgets('every exam is shown in the list', (tester) async {
      await tester.pumpWidget(const ExamScheduleApp());

      // The list is lazy, so scroll to each exam before checking it.
      for (final exam in sortExamsChronologically(allExams)) {
        await tester.scrollUntilVisible(find.text(exam.subjectName), 200);
        expect(find.text(exam.subjectName), findsOneWidget);
      }
    });

    testWidgets('the first card is the earliest exam', (tester) async {
      await tester.pumpWidget(const ExamScheduleApp());

      final firstCard = tester.widget<ExamCard>(find.byType(ExamCard).first);
      final earliest = sortExamsChronologically(allExams).first;
      expect(firstCard.exam, same(earliest));
    });
  });

  group('Navigation and details screen', () {
    testWidgets('every card opens the details of the correct exam', (
      tester,
    ) async {
      await tester.pumpWidget(const ExamScheduleApp());

      for (final exam in sortExamsChronologically(allExams)) {
        await tester.scrollUntilVisible(find.text(exam.subjectName), 200);
        await tester.pumpAndSettle();
        await tester.tap(find.text(exam.subjectName));
        await tester.pumpAndSettle();

        expect(find.text('Детали за испитот'), findsOneWidget);
        expect(find.text(exam.subjectName), findsOneWidget);
        expect(find.text(formatFullDate(exam.dateTime)), findsOneWidget);
        expect(find.text('${formatTime(exam.dateTime)} часот'), findsOneWidget);
        for (final room in exam.rooms) {
          expect(find.text(room), findsOneWidget);
        }

        expect(
          find.text(
            exam.isPast
                ? 'Испитот се одржа пред:'
                : 'До испитот преостануваат:',
          ),
          findsOneWidget,
        );
        expect(
          find.textContaining(RegExp(r'^\d+ дена, \d+ часа$')),
          findsOneWidget,
        );

        await tester.pageBack();
        await tester.pumpAndSettle();
      }
    });

    testWidgets('upcoming exam shows the remaining time', (tester) async {
      final exam = Exam(
        subjectName: 'Иден испит',
        dateTime: DateTime.now().add(
          const Duration(days: 5, hours: 3, minutes: 30),
        ),
        rooms: ['Лаб 2'],
      );
      await tester.pumpWidget(MaterialApp(home: ExamDetailsScreen(exam: exam)));

      expect(find.text('Претстоен'), findsOneWidget);
      expect(find.text('До испитот преостануваат:'), findsOneWidget);
      expect(find.text('5 дена, 3 часа'), findsOneWidget);
    });

    testWidgets('past exam shows how long ago it took place', (tester) async {
      final exam = Exam(
        subjectName: 'Минат испит',
        dateTime: DateTime.now().subtract(
          const Duration(days: 2, hours: 4, minutes: 30),
        ),
        rooms: ['Лаб 3'],
      );
      await tester.pumpWidget(MaterialApp(home: ExamDetailsScreen(exam: exam)));

      expect(find.text('Поминат'), findsOneWidget);
      expect(find.text('Испитот се одржа пред:'), findsOneWidget);
      expect(find.text('2 дена, 4 часа'), findsOneWidget);
    });
  });

  group('Different screen sizes', () {
    Future<void> openEveryExam(WidgetTester tester) async {
      await tester.pumpWidget(const ExamScheduleApp());
      for (final exam in sortExamsChronologically(allExams)) {
        await tester.scrollUntilVisible(find.text(exam.subjectName), 200);
        await tester.pumpAndSettle();
        await tester.tap(find.text(exam.subjectName));
        await tester.pumpAndSettle();
        expect(find.text('Детали за испитот'), findsOneWidget);
        await tester.pageBack();
        await tester.pumpAndSettle();
      }
    }

    testWidgets('small phone (320x640) with large text', (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      tester.platformDispatcher.textScaleFactorTestValue = 1.3;
      addTearDown(tester.view.reset);
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

      await openEveryExam(tester);
      expect(find.text('Распоред за испити - $studentIndex'), findsOneWidget);
    });

    testWidgets('tablet in landscape (1280x800)', (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await openEveryExam(tester);
      expect(find.text('Вкупно испити: ${allExams.length}'), findsOneWidget);
    });
  });
}
