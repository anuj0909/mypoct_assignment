class ActivityFeedItem {
  const ActivityFeedItem({
    required this.id,
    required this.title,
    required this.body,
    required this.timestamp,
    required this.iconAsset,
    this.onTap,
  });

  final String id;

  final String title;

  final String body;

  final String timestamp;

  final String iconAsset;

  final void Function()? onTap;
}
