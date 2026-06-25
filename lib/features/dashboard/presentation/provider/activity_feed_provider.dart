import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/humanoid_assets.dart';
import 'package:task_apk/features/dashboard/data/models/activity_feed_item.dart';

final activityFeedProvider = Provider<List<ActivityFeedItem>>((ref) {
  return const <ActivityFeedItem>[
    ActivityFeedItem(
      id: 'feed_order_created_1',
      title: 'New order created',
      body: 'New Order Created with Order',
      timestamp: '09:00 AM',
      iconAsset: HumanoidAssets.iconOrderCreated,
    ),
  ];
});
