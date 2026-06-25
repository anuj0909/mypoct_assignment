import 'package:flutter/material.dart';
import 'package:task_apk/core/constants/humanoid_colors.dart';
import 'package:task_apk/core/constants/humanoid_text_styles.dart';
import 'package:task_apk/features/dashboard/presentation/widgets/humanoid_svg_icon.dart';
import '../../../../core/constants/humanoid_assets.dart';
import '../../../../core/constants/humanoid_dimens.dart';

class HumanoidGreetingHeader extends StatelessWidget {
  const HumanoidGreetingHeader({
    super.key,
    required this.userName,
    this.onSearchTap,
  });

  final String userName;
  final VoidCallback? onSearchTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              RichText(
                text: TextSpan(
                  style: HumanoidTextStyles.greetingRegular,
                  children: [
                    const TextSpan(text: 'Welcome, '),
                    TextSpan(
                      text: '$userName !!',
                      style: HumanoidTextStyles.greetingBold,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: HumanoidDimens.space4),
              Text(
                'here is your dashboard....',
                style: HumanoidTextStyles.subtitle,
              ),
            ],
          ),
        ),
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 24,
                spreadRadius: 0,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Material(
            color: HumanoidColors.surface,
            shape: const CircleBorder(),
            elevation: 1,
            child: InkWell(
              onTap: onSearchTap,
              customBorder: const CircleBorder(),
              child: const Padding(
                padding: EdgeInsets.all(HumanoidDimens.space12),
                child: HumanoidSvgIcon(
                  assetPath: HumanoidAssets.iconSearch,
                  size: 20,
                  color: HumanoidColors.navy,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
