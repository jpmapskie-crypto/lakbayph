import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../../data/models/place.dart';

/// A reusable thumbnail widget that displays a place's cover image,
/// falling back to its emoji icon on a tinted background.
class PlaceThumbnail extends StatelessWidget {
  final Place place;
  final double size;
  final double? width;
  final double? height;
  final double radius;
  final double emojiSize;

  const PlaceThumbnail({
    super.key,
    required this.place,
    this.size = 56,
    this.width,
    this.height,
    this.radius = 14,
    this.emojiSize = 28,
  });

  @override
  Widget build(BuildContext context) {
    final w = width ?? size;
    final h = height ?? size;
    final emojiFallback = Container(
      width: w,
      height: h,
      decoration: BoxDecoration(
        color: AppColors.emerald100,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Center(
        child: Text(
          place.coverEmoji,
          style: TextStyle(fontSize: emojiSize),
        ),
      ),
    );

    // Icon-only mode — always show emoji on tinted background.
    return emojiFallback;
  }
}
