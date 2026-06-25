import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:task_apk/core/constants/humanoid_colors.dart';
import 'package:task_apk/core/constants/humanoid_text_styles.dart';
import '../../../../core/constants/humanoid_dimens.dart';

class HumanoidDateHeader extends StatelessWidget {
  const HumanoidDateHeader({
    super.key,
    required this.selectedDate,
    this.onTimelineTap,
    this.onCalendarTap,
  });

  final DateTime selectedDate;
  final VoidCallback? onTimelineTap;
  final VoidCallback? onCalendarTap;

  @override
  Widget build(BuildContext context) {
    final formattedDate = DateFormat("MMMM, dd yyyy").format(selectedDate);
    final monthYear =
        DateFormat('MMM, yyyy').format(selectedDate).toUpperCase();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(formattedDate, style: HumanoidTextStyles.dateLabel),
            ),
            _PillButton(
              label: 'TIMELINE',
              trailingIcon: Icons.keyboard_arrow_down_rounded,
              onTap: onTimelineTap,
            ),
            const SizedBox(width: HumanoidDimens.space8),
            _PillButton(
              label: monthYear,
              leadingIcon: Icons.calendar_today_outlined,
              onTap: onCalendarTap,
            ),
          ],
        ),
        const SizedBox(height: HumanoidDimens.space8),
        Text('Today', style: HumanoidTextStyles.sectionHeading),
      ],
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.label,
    this.leadingIcon,
    this.trailingIcon,
    this.onTap,
  });

  final String label;
  final IconData? leadingIcon;
  final IconData? trailingIcon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(HumanoidDimens.radiusPill),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: HumanoidColors.surface,
        borderRadius: BorderRadius.circular(HumanoidDimens.radiusPill),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(HumanoidDimens.radiusPill),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HumanoidDimens.space12,
              vertical: HumanoidDimens.space8,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (leadingIcon != null) ...[
                  Icon(leadingIcon, size: 14, color: HumanoidColors.navy),
                  const SizedBox(width: HumanoidDimens.space4),
                ],
                Text(label, style: HumanoidTextStyles.pillButton),
                if (trailingIcon != null)
                  Icon(trailingIcon, size: 16, color: HumanoidColors.navy),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
