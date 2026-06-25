import 'package:flutter/material.dart';
import 'package:task_apk/core/constants/humanoid_colors.dart';
import 'package:task_apk/core/constants/humanoid_text_styles.dart';
import '../../../../core/constants/humanoid_dimens.dart';
import '../../data/models/date_strip_day.dart';

class HumanoidDateStrip extends StatelessWidget {
  const HumanoidDateStrip({
    super.key,
    required this.days,
    this.onDaySelected,
  });

  final List<DateStripDay> days;
  final void Function(DateTime date)? onDaySelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: HumanoidDimens.dateStripItemHeight,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          for (final day in days)
            Expanded(
              child: _DayCell(
                day: day,
                onTap: () => onDaySelected?.call(day.date),
              ),
            ),
        ],
      ),
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({required this.day, this.onTap});

  final DateStripDay day;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(HumanoidDimens.radiusSmall),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(day.weekdayLabel, style: HumanoidTextStyles.weekdayLabel),
          const SizedBox(height: HumanoidDimens.space8),
          Text(
            day.dayNumber,
            style: day.isSelected
                ? HumanoidTextStyles.dayNumberSelected
                : HumanoidTextStyles.dayNumber,
          ),
          const SizedBox(height: HumanoidDimens.space4),
          if (day.isSelected)
            Container(
              width: 5,
              height: 5,
              decoration: const BoxDecoration(
                color: HumanoidColors.teal,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
