import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task_apk/core/constants/humanoid_colors.dart';
import '../../../../core/constants/humanoid_assets.dart';
import '../../data/models/hero_card_data.dart';

final heroCardsProvider = Provider<List<HeroCardData>>((ref) {
  final avatars = HumanoidAssets.stackedAvatarPlaceholders;

  return <HeroCardData>[
    HeroCardData(
      id: 'orders',
      backgroundColor: HumanoidColors.skyBlue,
      illustrationAsset: HumanoidAssets.illustrationOrders,
      ctaLabel: 'Orders',
      ctaColor: HumanoidColors.orange,
      badge: HeroCardBadge(
        backgroundColor: HumanoidColors.orange,
        boldValue: '3',
        text: 'active orders from',
        avatarUrls: avatars.sublist(0, 3),
      ),
      stats: [
        HeroCardStat(
          value: '02',
          label: 'Pending',
          caption: 'Orders from',
          avatarUrls: avatars.sublist(3, 5),
        ),
      ],
    ),
    HeroCardData(
      id: 'subscriptions',
      backgroundColor: HumanoidColors.mustardYellow,
      illustrationAsset: HumanoidAssets.illustrationSubscriptions,
      ctaLabel: 'Subscriptions',
      ctaColor: HumanoidColors.royalBlue,
      badge: HeroCardBadge(
        backgroundColor: HumanoidColors.royalBlue,
        boldValue: '03',
        text: 'deliveries',
        avatarUrls: avatars.sublist(0, 3),
      ),
      stats: const [
        HeroCardStat(value: '10', label: 'Active', caption: 'Subscriptions'),
        HeroCardStat(value: '119', label: 'Pending', caption: 'Deliveries'),
      ],
    ),
    HeroCardData(
      id: 'customers',
      backgroundColor: HumanoidColors.teal,
      illustrationAsset: HumanoidAssets.illustrationCustomers,
      ctaLabel: 'View Customers',
      ctaColor: HumanoidColors.magenta,
      badge: HeroCardBadge(
        backgroundColor: HumanoidColors.magenta,
        boldValue: '15',
        text: 'New customers',
        avatarUrls: avatars.sublist(0, 3),
        showAddButton: true,
      ),
      stats: [
        const HeroCardStat(value: '1.8%', showTrendIcon: true),
        HeroCardStat(
          value: '10',
          label: 'Active',
          caption: 'Customers',
          avatarUrls: avatars.sublist(2, 5),
        ),
      ],
    ),
  ];
});

final heroCarouselIndexProvider = StateProvider<int>((ref) => 0);
