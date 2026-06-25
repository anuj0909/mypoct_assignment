import 'package:flutter/material.dart';
import 'package:task_apk/core/constants/humanoid_colors.dart';

class HumanoidAvatarStack extends StatelessWidget {
  const HumanoidAvatarStack({
    super.key,
    required this.avatarUrls,
    this.size = 32,
    this.overlap = 18,
    this.borderColor = Colors.white,
    this.borderWidth = 2,
    this.trailing,
    this.maxVisible,
  });

  final List<String> avatarUrls;

  final double size;

  final double overlap;

  final Color borderColor;

  final double borderWidth;

  final Widget? trailing;

  final int? maxVisible;

  @override
  Widget build(BuildContext context) {
    final visibleCount = maxVisible == null
        ? avatarUrls.length
        : avatarUrls.length.clamp(0, maxVisible!);
    final overflow = avatarUrls.length - visibleCount;

    final totalWidth =
        visibleCount == 0 ? 0.0 : overlap * (visibleCount - 1) + size;

    return SizedBox(
      height: size,
      width: totalWidth + (trailing != null ? size : 0),
      child: Stack(
        children: [
          for (var i = 0; i < visibleCount; i++)
            Positioned(
              left: i * overlap,
              child: _AvatarCircle(
                imagePath: avatarUrls[i],
                size: size,
                borderColor: borderColor,
                borderWidth: borderWidth,
                overlayLabel: (i == visibleCount - 1 && overflow > 0)
                    ? '+$overflow'
                    : null,
              ),
            ),
          if (trailing != null)
            Positioned(left: visibleCount * overlap, child: trailing!),
        ],
      ),
    );
  }
}

class _AvatarCircle extends StatelessWidget {
  const _AvatarCircle({
    required this.imagePath,
    required this.size,
    required this.borderColor,
    required this.borderWidth,
    this.overlayLabel,
  });

  final String imagePath;
  final double size;
  final Color borderColor;
  final double borderWidth;
  final String? overlayLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: borderWidth),
        color: HumanoidColors.divider,
        image: DecorationImage(
          image: AssetImage(imagePath),
          fit: BoxFit.cover,
          onError: (_, __) {},
        ),
      ),
      child: overlayLabel == null
          ? null
          : Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withValues(alpha: 0.45),
              ),
              alignment: Alignment.center,
              child: Text(
                overlayLabel!,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: size * 0.3,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
    );
  }
}
