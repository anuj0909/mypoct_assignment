import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:task_apk/core/constants/humanoid_colors.dart';
import 'package:task_apk/features/dashboard/presentation/widgets/humanoid_svg_icon.dart';
import '../../../../core/constants/humanoid_assets.dart';
import '../../../../core/constants/humanoid_dimens.dart';

class HumanoidTopBar extends StatelessWidget {
  const HumanoidTopBar({
    super.key,
    this.notificationCount = 0,
    this.onMenuTap,
    this.onWishlistTap,
    this.onNotificationsTap,
    this.onProfileTap,
  });

  final int notificationCount;
  final VoidCallback? onMenuTap;
  final VoidCallback? onWishlistTap;
  final VoidCallback? onNotificationsTap;
  final VoidCallback? onProfileTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _CircleIconButton(
          assetPath: HumanoidAssets.iconMenu,
          onTap: onMenuTap,
          size: 36,
        ),
        Row(
          children: [
            _CircleIconButton(
              assetPath: HumanoidAssets.iconHeart,
              onTap: onWishlistTap,
              size: 28,
            ),
            const SizedBox(width: HumanoidDimens.space12),
            _NotificationButton(
              count: notificationCount,
              onTap: onNotificationsTap,
            ),
            const SizedBox(width: HumanoidDimens.space12),
            _ProfileAvatar(onTap: onProfileTap),
          ],
        ),
      ],
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton(
      {required this.assetPath, this.onTap, required this.size});

  final String assetPath;
  final VoidCallback? onTap;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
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
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: SizedBox(
            width: HumanoidDimens.topBarIconButtonSize,
            height: HumanoidDimens.topBarIconButtonSize,
            child: Center(
              child: HumanoidSvgIcon(
                assetPath: assetPath,
                size: size,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NotificationButton extends StatelessWidget {
  const _NotificationButton({required this.count, this.onTap});

  final int count;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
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
            shape: const CircleBorder(),
            child: InkWell(
              onTap: onTap,
              customBorder: const CircleBorder(),
              child: const SizedBox(
                width: HumanoidDimens.topBarIconButtonSize,
                height: HumanoidDimens.topBarIconButtonSize,
                child: Center(
                  child: HumanoidSvgIcon(
                    assetPath: HumanoidAssets.iconBell,
                    size: 32,
                  ),
                ),
              ),
            ),
          ),
        ),
        if (count > 0)
          Positioned(
            top: 4,
            right: 4,
            child: Container(
              padding: const EdgeInsets.all(4),
              constraints: const BoxConstraints(minWidth: 14, minHeight: 14),
              decoration: const BoxDecoration(
                color: HumanoidColors.notificationBadge,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                count > 9 ? '9+' : '$count',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _ProfileAvatar extends StatelessWidget {
  const _ProfileAvatar({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      customBorder: CircleBorder(),
      child: Container(
        width: HumanoidDimens.topBarIconButtonSize,
        height: HumanoidDimens.topBarIconButtonSize,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: HumanoidColors.divider,
        ),
        child: Image.asset(
          HumanoidAssets.profileAvatar,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
