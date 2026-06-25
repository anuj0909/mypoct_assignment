import 'package:flutter/material.dart';
import 'package:task_apk/core/constants/humanoid_colors.dart';
import 'package:task_apk/core/constants/humanoid_text_styles.dart';
import 'package:task_apk/features/dashboard/presentation/widgets/humanoid_svg_icon.dart';
import '../../../../core/constants/humanoid_assets.dart';
import '../../../../core/constants/humanoid_dimens.dart';

import '../../data/models/bottom_nav_item_data.dart';

class HumanoidBottomNavBar extends StatelessWidget {
  const HumanoidBottomNavBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onItemSelected,
    this.onFabTap,
  });

  final List<BottomNavItemData> items;
  final int selectedIndex;
  final void Function(int index) onItemSelected;
  final VoidCallback? onFabTap;

  @override
  Widget build(BuildContext context) {
    final mid = (items.length / 2).ceil();
    final leftItems = items.sublist(0, mid);
    final rightItems = items.sublist(mid);

    return Container(
      height: HumanoidDimens.bottomNavHeight,
      decoration: const BoxDecoration(
        color: HumanoidColors.surface,
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 16,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Row(
            children: [
              for (var i = 0; i < leftItems.length; i++)
                Expanded(
                  child: _NavBarItem(
                    data: leftItems[i],
                    isSelected: selectedIndex == i,
                    onTap: () => onItemSelected(i),
                  ),
                ),
              const SizedBox(width: HumanoidDimens.fabSize),
              for (var i = 0; i < rightItems.length; i++)
                Expanded(
                  child: _NavBarItem(
                    data: rightItems[i],
                    isSelected: selectedIndex == mid + i,
                    onTap: () => onItemSelected(mid + i),
                  ),
                ),
            ],
          ),
          Positioned(
            top: -HumanoidDimens.space24,
            child: _FabButton(onTap: onFabTap),
          ),
        ],
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  const _NavBarItem({
    required this.data,
    required this.isSelected,
    required this.onTap,
  });

  final BottomNavItemData data;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? HumanoidColors.navy : HumanoidColors.navInactive;

    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          HumanoidSvgIcon(assetPath: data.iconAsset, size: 22, color: color),
          const SizedBox(height: HumanoidDimens.space4),
          Text(
            data.label,
            style: HumanoidTextStyles.navLabel.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}

class _FabButton extends StatelessWidget {
  const _FabButton({this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: HumanoidColors.fabBackground,
      shape: const CircleBorder(),
      elevation: 4,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: HumanoidDimens.fabSize,
          height: HumanoidDimens.fabSize,
          child: Center(
            child: HumanoidSvgIcon(
              assetPath: HumanoidAssets.navAdd,
              size: 22,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
