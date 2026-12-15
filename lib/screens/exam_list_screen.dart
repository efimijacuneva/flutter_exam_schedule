import 'package:material_ui/material_ui.dart';

import '../data/exam_data.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_count_badge.dart';
import 'exam_details_screen.dart';

class ExamListScreen extends StatelessWidget {
  final String studentIndex;

  const ExamListScreen({super.key, required this.studentIndex});

  @override
  Widget build(BuildContext context) {
    final exams = sortExamsChronologically(allExams);

    return Scaffold(
      appBar: AppBar(
        // Scales the title down on small screens so the index is not cut off.
        title: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text('Распоред за испити - $studentIndex'),
        ),
      ),
      body: Center(
        // Limits the list width on tablets.
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 10),
            itemCount: exams.length,
            itemBuilder: (context, index) {
              final exam = exams[index];
              return ExamCard(
                exam: exam,
                onTap: () => _openDetails(context, exam),
              );
            },
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: ExamCountBadge(count: exams.length),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openDetails(BuildContext context, Exam exam) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => ExamDetailsScreen(exam: exam)),
    );
  }
}
