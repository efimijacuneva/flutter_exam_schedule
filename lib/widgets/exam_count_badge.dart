import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

class ExamCountBadge extends StatelessWidget {
  final int count;

  const ExamCountBadge({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: const Icon(Icons.school_outlined, color: AppColors.gold),
      label: Text('Вкупно испити: $count'),
      labelStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
        color: Colors.white,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
      ),
      backgroundColor: AppColors.navy,
      side: BorderSide.none,
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    );
  }
}
