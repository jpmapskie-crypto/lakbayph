import 'package:flutter/material.dart';

import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';

class ComfortScorePill extends StatelessWidget {
  final double score; // 0..10
  final bool large;
  final bool showLabel;

  const ComfortScorePill({
    super.key,
    required this.score,
    this.large = false,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    final color = AppColors.comfortColor(score);
    final padding = large
        ? const EdgeInsets.symmetric(horizontal: 14, vertical: 8)
        : const EdgeInsets.symmetric(horizontal: 10, vertical: 5);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [color, color.withValues(alpha: 0.8)],
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.32),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.eco_rounded,
            size: large ? 16 : 12,
            color: Colors.white,
          ),
          const SizedBox(width: 4),
          Text(
            score.toStringAsFixed(1),
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: large ? 15 : 12,
              letterSpacing: -0.1,
            ),
          ),
          if (showLabel && large) ...[
            const SizedBox(width: 6),
            const Text(
              'Comfort',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
