import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../theme/app_colors.dart';
import '../utils/date_formatter.dart';
import 'exam_status_chip.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({super.key, required this.exam, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final accentColor = isPast ? AppColors.past : AppColors.upcoming;
    final iconColor = isPast ? AppColors.pastText : AppColors.upcomingText;
    final textTheme = Theme.of(context).textTheme;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      color: isPast ? AppColors.pastCard : AppColors.upcomingCard,
      elevation: isPast ? 0.5 : 2,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: isPast
            ? BorderSide.none
            : const BorderSide(color: AppColors.cardBorder),
      ),
      // Needed so the left border follows the rounded corners.
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            border: Border(left: BorderSide(color: accentColor, width: 6)),
          ),
          padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: isPast ? AppColors.pastText : AppColors.navy,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ExamStatusChip(isPast: isPast),
                ],
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 20,
                runSpacing: 6,
                children: [
                  _InfoItem(
                    icon: Icons.calendar_today_outlined,
                    text: formatDate(exam.dateTime),
                    color: iconColor,
                  ),
                  _InfoItem(
                    icon: Icons.access_time,
                    text: formatTime(exam.dateTime),
                    color: iconColor,
                  ),
                ],
              ),
              const SizedBox(height: 6),
              _InfoItem(
                icon: Icons.meeting_room_outlined,
                text: exam.rooms.join(', '),
                color: iconColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _InfoItem({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }
}
