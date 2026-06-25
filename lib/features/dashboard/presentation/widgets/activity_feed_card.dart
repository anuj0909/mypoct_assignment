import 'package:flutter/material.dart';
import 'package:task_apk/core/constants/humanoid_colors.dart';
import 'package:task_apk/core/constants/humanoid_text_styles.dart';
import 'package:task_apk/features/dashboard/presentation/widgets/humanoid_svg_icon.dart';
import '../../../../core/constants/humanoid_assets.dart';
import '../../../../core/constants/humanoid_dimens.dart';

import '../../data/models/activity_feed_item.dart';

class HumanoidActivityFeedCard extends StatelessWidget {
  const HumanoidActivityFeedCard({super.key, required this.item});

  final ActivityFeedItem item;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: HumanoidColors.surface,
      borderRadius: BorderRadius.circular(HumanoidDimens.radiusMedium),
      child: InkWell(
        onTap: item.onTap,
        borderRadius: BorderRadius.circular(HumanoidDimens.radiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(HumanoidDimens.space32),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.title, style: HumanoidTextStyles.feedTitle),
                    const SizedBox(height: HumanoidDimens.space8),
                    Text(item.body, style: HumanoidTextStyles.feedBody),
                    const SizedBox(height: HumanoidDimens.space12),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.timestamp,
                          style: HumanoidTextStyles.feedTimestamp,
                        ),
                        const SizedBox(height: HumanoidDimens.space8),
                        const Icon(
                          Icons.arrow_forward,
                          size: 18,
                          color: HumanoidColors.orange,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(width: 60),
              Container(
                width: 70,
                height: 70,
                decoration: const BoxDecoration(
                  color: HumanoidColors.orange,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: Center(
                  child: HumanoidSvgIcon(
                    assetPath: item.iconAsset,
                    size: 52,
                    color: HumanoidColors.surface,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
