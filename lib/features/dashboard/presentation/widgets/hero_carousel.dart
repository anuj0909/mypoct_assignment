import 'package:flutter/material.dart';
import 'package:task_apk/core/constants/humanoid_colors.dart';
import 'package:task_apk/core/constants/humanoid_dimens.dart';
import 'package:task_apk/features/dashboard/presentation/provider/hero_cards_provider.dart';
import 'humanoid_hero_card.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class HumanoidHeroCarousel extends ConsumerStatefulWidget {
  const HumanoidHeroCarousel({super.key, this.onCtaTap});

  final void Function(String cardId)? onCtaTap;

  @override
  ConsumerState<HumanoidHeroCarousel> createState() =>
      _HumanoidHeroCarouselState();
}

class _HumanoidHeroCarouselState extends ConsumerState<HumanoidHeroCarousel> {
  late final PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cards = ref.watch(heroCardsProvider);
    final activeIndex = ref.watch(heroCarouselIndexProvider);

    return Column(
      children: [
        SizedBox(
          height: HumanoidDimens.heroCardHeight,
          child: PageView.builder(
            controller: _pageController,
            itemCount: cards.length,
            onPageChanged: (index) {
              ref.read(heroCarouselIndexProvider.notifier).state = index;
            },
            itemBuilder: (context, index) {
              final card = cards[index];
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: HumanoidDimens.space4,
                ),
                child: HumanoidHeroCard(
                  data: card,
                  onCtaTap: () => widget.onCtaTap?.call(card.id),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: HumanoidDimens.space12),
        _DotIndicator(count: cards.length, activeIndex: activeIndex),
      ],
    );
  }
}

class _DotIndicator extends StatelessWidget {
  const _DotIndicator({required this.count, required this.activeIndex});

  final int count;
  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(count, (i) {
        final isActive = i == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: isActive ? 20 : 6,
          height: 6,
          decoration: BoxDecoration(
            color: isActive ? HumanoidColors.navy : HumanoidColors.divider,
            borderRadius: BorderRadius.circular(HumanoidDimens.radiusPill),
          ),
        );
      }),
    );
  }
}
