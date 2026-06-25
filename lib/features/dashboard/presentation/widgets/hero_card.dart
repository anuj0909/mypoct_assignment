import 'package:flutter/material.dart';
import 'package:task_apk/core/constants/humanoid_colors.dart';
import 'package:task_apk/core/constants/humanoid_text_styles.dart';
import 'package:task_apk/features/dashboard/presentation/widgets/humanoid_avatar_stack.dart';
import 'package:task_apk/features/dashboard/presentation/widgets/humanoid_svg_icon.dart';
import '../../../../core/constants/humanoid_dimens.dart';

import '../../data/models/hero_card_data.dart';

class HumanoidHeroCard extends StatelessWidget {
  const HumanoidHeroCard({super.key, required this.data, this.onCtaTap});

  final HeroCardData data;
  final VoidCallback? onCtaTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      height: HumanoidDimens.heroCardHeight,
      decoration: BoxDecoration(
        color: data.backgroundColor,
        borderRadius: BorderRadius.circular(HumanoidDimens.heroCardRadius),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(HumanoidDimens.heroCardRadius),
        child: Stack(
          children: [
            Positioned(
              left: 8,
              top: 18,
              child: Container(
                width: 150,
                height: 150,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFFFF3D6),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: FittedBox(
                    fit: BoxFit.contain,
                    child: HumanoidSvgIcon(
                      assetPath: data.illustrationAsset,
                      size: 160,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              left: HumanoidDimens.space32,
              bottom: HumanoidDimens.space4,
              child: _CtaButton(
                label: data.ctaLabel,
                color: data.ctaColor,
                onTap: onCtaTap,
              ),
            ),
            Positioned(
              right: 20,
              top: data.badge == null ? 22 : 85,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (var i = 0; i < data.stats.length; i++) ...[
                    _StatBlock(stat: data.stats[i]),
                    if (i != data.stats.length - 1)
                      const SizedBox(height: HumanoidDimens.space12),
                  ],
                ],
              ),
            ),
            if (data.badge != null)
              Positioned(
                right: 4,
                top: 1,
                child: _BadgePill(badge: data.badge!),
              ),
          ],
        ),
      ),
    );
  }
}

class _CtaButton extends StatelessWidget {
  const _CtaButton({required this.label, required this.color, this.onTap});

  final String label;
  final Color color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Material(
        color: color,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(HumanoidDimens.radiusPill),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: HumanoidDimens.space16,
              vertical: HumanoidDimens.space12,
            ),
            child: Text(label, style: HumanoidTextStyles.ctaButton),
          ),
        ),
      ),
    );
  }
}

class _StraddlingPill extends StatelessWidget {
  const _StraddlingPill({
    required this.color,
    required this.content,
    this.avatarUrls = const <String>[],
    this.showAddButton = false,
    this.borderRadius,
  });

  final Color color;
  final Widget content;
  final List<String> avatarUrls;
  final bool showAddButton;
  final BorderRadius? borderRadius;

  static const double _avatarSize = HumanoidDimens.avatarSizeSmall; // 28

  static const double _gapAboveAvatars = 6;

  @override
  Widget build(BuildContext context) {
    final hasAvatars = avatarUrls.isNotEmpty;

    final insideReserve = hasAvatars ? _gapAboveAvatars + _avatarSize / 2 : 0.0;
    final outsideReserve = hasAvatars ? _avatarSize / 2 : 0.0;

    return Padding(
      padding: EdgeInsets.only(bottom: outsideReserve),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            decoration: BoxDecoration(
              color: color,
              borderRadius: borderRadius ??
                  BorderRadius.circular(HumanoidDimens.radiusMedium),
            ),
            padding: EdgeInsets.fromLTRB(
              HumanoidDimens.space12,
              HumanoidDimens.space8,
              HumanoidDimens.space12,
              HumanoidDimens.space8 + insideReserve,
            ),
            child: content,
          ),
          if (hasAvatars)
            Positioned(
              left: HumanoidDimens.space12,
              bottom: -outsideReserve,
              child: HumanoidAvatarStack(
                avatarUrls: avatarUrls,
                size: _avatarSize,
                overlap: 16,
                borderColor: HumanoidColors.magenta,
                trailing: showAddButton
                    ? const _AddAvatarButton(size: _avatarSize)
                    : null,
              ),
            ),
        ],
      ),
    );
  }
}

class _AddAvatarButton extends StatelessWidget {
  const _AddAvatarButton({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE7E9EE), width: 1.5),
      ),
      child: Icon(Icons.add, size: size * 0.55, color: Colors.grey.shade500),
    );
  }
}

class _StatBlock extends StatelessWidget {
  const _StatBlock({required this.stat});

  final HeroCardStat stat;

  @override
  Widget build(BuildContext context) {
    return _StraddlingPill(
      color: Colors.white,
      avatarUrls: stat.avatarUrls,
      showAddButton: stat.showAddButton,
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(stat.value, style: HumanoidTextStyles.statNumber),
              if (stat.showTrendIcon) ...[
                const SizedBox(width: HumanoidDimens.space4),
                const Padding(
                  padding: EdgeInsets.only(bottom: 2),
                  child: Icon(
                    Icons.trending_up_rounded,
                    size: 18,
                    color: Colors.green,
                  ),
                ),
              ],
              if (stat.label.isNotEmpty) ...[
                const SizedBox(width: HumanoidDimens.space4),
                Text(stat.label, style: HumanoidTextStyles.statLabelInline),
              ],
            ],
          ),
          if (stat.caption.isNotEmpty)
            Text(stat.caption, style: HumanoidTextStyles.statCaption),
        ],
      ),
    );
  }
}

class _BadgePill extends StatelessWidget {
  const _BadgePill({required this.badge});

  final HeroCardBadge badge;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 180),
      child: _StraddlingPill(
        color: badge.backgroundColor,
        avatarUrls: badge.avatarUrls,
        showAddButton: badge.showAddButton,
        content: RichText(
          text: TextSpan(
            style: HumanoidTextStyles.badgeText,
            children: [
              if (badge.boldValue != null)
                TextSpan(
                  text: '${badge.boldValue} ',
                  style: HumanoidTextStyles.badgeNumberBold,
                ),
              if (badge.text != null) TextSpan(text: badge.text),
            ],
          ),
        ),
      ),
    );
  }
}
