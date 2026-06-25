import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class HumanoidSvgIcon extends StatelessWidget {
  const HumanoidSvgIcon({
    super.key,
    required this.assetPath,
    this.size = 24,
    this.color,
  });

  final String assetPath;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: SvgPicture.asset(
        assetPath,
        width: size,
        height: size,
        colorFilter:
            color == null ? null : ColorFilter.mode(color!, BlendMode.srcIn),
        placeholderBuilder: (_) => _fallback(),
      ),
    );
  }

  Widget _fallback() {
    return SizedBox(
      width: size,
      height: size,
      child: Icon(
        Icons.image_outlined,
        size: size * 0.7,
        color: color?.withValues(alpha: 0.4) ?? Colors.grey.shade400,
      ),
    );
  }
}
