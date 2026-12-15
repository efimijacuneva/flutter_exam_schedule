import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../theme/app_colors.dart';
import '../utils/date_formatter.dart';
import '../widgets/exam_status_chip.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.isPastAt(now);
    final difference = exam.dateTime.difference(now); // negative if past
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Детали за испитот')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Subject name and status.
              _SectionCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ExamStatusChip(isPast: isPast),
                    const SizedBox(height: 12),
                    Text(
                      exam.subjectName,
                      style: textTheme.headlineSmall?.copyWith(
                        color: AppColors.navy,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _CountdownCard(
                isPast: isPast,
                timeText: formatDaysAndHours(difference),
              ),
              const SizedBox(height: 12),
              // Date, time and rooms.
              _SectionCard(
                child: Column(
                  children: [
                    _DetailRow(
                      icon: Icons.calendar_month_outlined,
                      label: 'Датум',
                      child: Text(
                        formatFullDate(exam.dateTime),
                        style: textTheme.titleMedium,
                      ),
                    ),
                    const Divider(height: 28),
                    _DetailRow(
                      icon: Icons.access_time,
                      label: 'Време',
                      child: Text(
                        '${formatTime(exam.dateTime)} часот',
                        style: textTheme.titleMedium,
                      ),
                    ),
                    const Divider(height: 28),
                    _DetailRow(
                      icon: Icons.meeting_room_outlined,
                      label: 'Простории',
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final room in exam.rooms)
                            Chip(
                              label: Text(room),
                              labelStyle: const TextStyle(
                                color: AppColors.navy,
                                fontWeight: FontWeight.w500,
                              ),
                              backgroundColor: AppColors.upcomingLight,
                              side: BorderSide.none,
                              shape: const StadiumBorder(),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final Widget child;

  const _SectionCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      elevation: 1,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.cardBorder),
      ),
      child: Padding(padding: const EdgeInsets.all(20), child: child),
    );
  }
}

class _CountdownCard extends StatelessWidget {
  final bool isPast;
  final String timeText;

  const _CountdownCard({required this.isPast, required this.timeText});

  @override
  Widget build(BuildContext context) {
    final accentColor = isPast ? AppColors.pastText : AppColors.gold;
    final textColor = isPast ? AppColors.pastText : Colors.white;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isPast ? AppColors.pastCard : AppColors.navy,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(
            isPast ? Icons.history : Icons.hourglass_bottom,
            size: 40,
            color: accentColor,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isPast
                      ? 'Испитот се одржа пред:'
                      : 'До испитот преостануваат:',
                  style: textTheme.bodyMedium?.copyWith(color: accentColor),
                ),
                const SizedBox(height: 4),
                Text(
                  timeText,
                  style: textTheme.headlineSmall?.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget child;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.upcomingText),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              child,
            ],
          ),
        ),
      ],
    );
  }
}
