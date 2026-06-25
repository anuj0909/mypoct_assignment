import 'package:flutter/material.dart';

class HeroCardStat {
  const HeroCardStat({
    required this.value,
    this.label = '',
    this.caption = '',
    this.avatarUrls = const <String>[],
    this.showTrendIcon = false,
    this.showAddButton = false,
  });

  final String value;

  final String label;

  final String caption;

  final List<String> avatarUrls;

  final bool showTrendIcon;

  final bool showAddButton;
}

class HeroCardBadge {
  const HeroCardBadge({
    required this.backgroundColor,
    this.boldValue,
    this.text,
    this.avatarUrls = const <String>[],
    this.showAddButton = false,
  });

  final Color backgroundColor;

  final String? boldValue;

  final String? text;

  final List<String> avatarUrls;

  final bool showAddButton;
}

class HeroCardData {
  const HeroCardData({
    required this.id,
    required this.backgroundColor,
    required this.illustrationAsset,
    required this.ctaLabel,
    required this.ctaColor,
    required this.stats,
    this.badge,
  });

  final String id;

  final Color backgroundColor;

  final String illustrationAsset;

  final String ctaLabel;

  final Color ctaColor;

  final List<HeroCardStat> stats;

  final HeroCardBadge? badge;
}
