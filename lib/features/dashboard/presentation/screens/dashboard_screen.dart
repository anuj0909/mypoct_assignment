import 'package:flutter/material.dart';
import 'package:task_apk/features/dashboard/presentation/provider/activity_feed_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:task_apk/features/dashboard/presentation/provider/bottom_nav_provider.dart';
import 'package:task_apk/features/dashboard/presentation/provider/date_strip_provider.dart';
import '../../../../core/constants/humanoid_dimens.dart';

import '../widgets/humanoid_activity_feed_card.dart';
import '../widgets/humanoid_bottom_nav_bar.dart';
import '../widgets/humanoid_date_header.dart';
import '../widgets/humanoid_date_strip.dart';
import '../widgets/humanoid_greeting_header.dart';
import '../widgets/humanoid_hero_carousel.dart';
import '../widgets/humanoid_top_bar.dart';

class HumanoidDashboardScreen extends ConsumerWidget {
  const HumanoidDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedDate = ref.watch(selectedDateProvider);
    final dateStripDays = ref.watch(dateStripWeekProvider);
    final feedItems = ref.watch(activityFeedProvider);
    final navItems = ref.watch(bottomNavItemsProvider);
    final selectedNavIndex = ref.watch(selectedNavIndexProvider);

    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(
                HumanoidDimens.screenHorizontalPadding,
                HumanoidDimens.space12,
                HumanoidDimens.screenHorizontalPadding,
                0,
              ),
              sliver: SliverList(
                delegate: SliverChildListDelegate(
                  [
                    const HumanoidTopBar(notificationCount: 2),
                    const SizedBox(height: HumanoidDimens.space20),
                    HumanoidGreetingHeader(
                      userName: 'Mypcot',
                      onSearchTap: () {},
                    ),
                    const SizedBox(height: HumanoidDimens.space20),
                    HumanoidHeroCarousel(
                      onCtaTap: (cardId) {},
                    ),
                    const SizedBox(height: HumanoidDimens.space24),
                    HumanoidDateHeader(
                      selectedDate: selectedDate,
                      onTimelineTap: () {},
                      onCalendarTap: () {},
                    ),
                    const SizedBox(height: HumanoidDimens.space12),
                    HumanoidDateStrip(
                      days: dateStripDays,
                      onDaySelected: (date) {
                        ref.read(selectedDateProvider.notifier).state = date;
                      },
                    ),
                    const SizedBox(height: HumanoidDimens.space20),
                  ],
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(
                horizontal: HumanoidDimens.screenHorizontalPadding,
              ),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => Padding(
                    padding: const EdgeInsets.only(
                      bottom: HumanoidDimens.space12,
                    ),
                    child: HumanoidActivityFeedCard(item: feedItems[index]),
                  ),
                  childCount: feedItems.length,
                ),
              ),
            ),
            const SliverPadding(
              padding: EdgeInsets.only(bottom: HumanoidDimens.space24),
            ),
          ],
        ),
      ),
      bottomNavigationBar: HumanoidBottomNavBar(
        items: navItems,
        selectedIndex: selectedNavIndex,
        onItemSelected: (index) {
          ref.read(selectedNavIndexProvider.notifier).state = index;
        },
        onFabTap: () {},
      ),
    );
  }
}
