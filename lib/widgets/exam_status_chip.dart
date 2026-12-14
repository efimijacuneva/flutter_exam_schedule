import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class ExamStatusChip extends StatelessWidget {
  final bool isPast;

  const ExamStatusChip({super.key, required this.isPast});

  @override
  Widget build(BuildContext context) {
    final color = isPast ? AppColors.pastText : AppColors.upcomingText;
    final backgroundColor = isPast
        ? AppColors.pastLight
        : AppColors.upcomingLight;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            isPast ? Icons.history : Icons.event_available,
            size: 14,
            color: color,
          ),
          const SizedBox(width: 4),
          Text(
            isPast ? 'Поминат' : 'Претстоен',
            style: Theme.of(context).textTheme.labelMedium
                ?.copyWith(color: color, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}
