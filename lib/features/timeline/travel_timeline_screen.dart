import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

class TravelTimelineScreen extends StatelessWidget {
  const TravelTimelineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Scaffold(
      backgroundColor: lk.canvas,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
        title: const Text('Travel Timeline'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(LucideIcons.share2),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH, 8, AppSpacing.screenH, 32),
        children: [
          _hero(context),
          const SizedBox(height: AppSpacing.lg),
          _statsRow(context),
          const SizedBox(height: AppSpacing.lg),
          _section('Top cities · 2026'),
          _topCity(context, '🏙️', 'Quezon City', 38, AppColors.emerald600),
          _topCity(context, '🌆', 'Makati', 21, AppColors.sky500),
          _topCity(context, '⛰️', 'Antipolo', 12, AppColors.warning),
          _topCity(context, '🏝️', 'Tagaytay', 6, AppColors.info),
          const SizedBox(height: AppSpacing.lg),
          _section('Comfort journey'),
          _comfortChart(context),
          const SizedBox(height: AppSpacing.lg),
          _section('Badges earned'),
          _badgeGrid(context),
          const SizedBox(height: AppSpacing.lg),
          _shareCard(context),
        ],
      ),
    );
  }

  Widget _hero(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  'Your year in journeys',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 11,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(LucideIcons.sparkles,
                  color: Colors.white, size: 18),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            '12,840 km',
            style: TextStyle(
              color: Colors.white,
              fontSize: 44,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
            ),
          ).animate().fadeIn().slideY(begin: 0.15, end: 0),
          const SizedBox(height: 4),
          Text(
            'across 84 trips · ₱34,210 saved with Lakbay AI',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.92),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _statsRow(BuildContext context) {
    return Row(
      children: [
        _stat(context, '84', 'Trips', LucideIcons.navigation),
        const SizedBox(width: 10),
        _stat(context, '38', 'CRs verified', LucideIcons.shieldCheck),
        const SizedBox(width: 10),
        _stat(context, '9.1', 'Avg Comfort', LucideIcons.star),
      ],
    );
  }

  Widget _stat(
      BuildContext context, String value, String label, IconData icon) {
    final lk = context.lk;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: lk.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.emerald600, size: 18),
            const SizedBox(height: 8),
            Text(value,
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.w800)),
            Text(label,
                style:
                    TextStyle(fontSize: 11, color: lk.textSecondary)),
          ],
        ),
      ),
    );
  }

  Widget _section(String text) => Padding(
        padding: const EdgeInsets.only(left: 4, bottom: 8, top: 4),
        child: Text(
          text.toUpperCase(),
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
            color: AppColors.lightTextSecondary,
          ),
        ),
      );

  Widget _topCity(BuildContext context, String emoji, String city, int trips,
      Color color) {
    final lk = context.lk;
    final pct = (trips / 38).clamp(0.0, 1.0);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: lk.border),
      ),
      child: Row(
        children: [
          Text(emoji, style: const TextStyle(fontSize: 28)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(city,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Stack(
                  children: [
                    Container(
                      height: 6,
                      decoration: BoxDecoration(
                        color: lk.border,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    FractionallySizedBox(
                      widthFactor: pct,
                      child: Container(
                        height: 6,
                        decoration: BoxDecoration(
                          color: color,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text('$trips trips',
              style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: lk.textSecondary)),
        ],
      ),
    );
  }

  Widget _comfortChart(BuildContext context) {
    final lk = context.lk;
    final months = ['J', 'F', 'M', 'A', 'M', 'J', 'J', 'A', 'S', 'O', 'N', 'D'];
    final values = [7.2, 7.8, 8.1, 8.4, 8.7, 8.5, 9.0, 9.2, 9.1, 9.3, 9.4, 9.5];
    final maxV = values.reduce((a, b) => a > b ? a : b);
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: lk.border),
      ),
      height: 160,
      child: Column(
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(12, (i) {
                final h = (values[i] / maxV) * 100;
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          height: h,
                          decoration: BoxDecoration(
                            gradient: AppColors.brandGradient,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: months
                .map((m) => Expanded(
                      child: Text(
                        m,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 10,
                            color: lk.textTertiary,
                            fontWeight: FontWeight.w600),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _badgeGrid(BuildContext context) {
    final badges = [
      ('🧭', 'Explorer Lv. 5'),
      ('🚻', 'CR Sentinel'),
      ('🌧️', 'Rainmaker'),
      ('🍢', 'Food Trip'),
      ('🛵', 'Commuter'),
      ('🏝️', 'Island Hopper'),
    ];
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: badges.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.9,
      ),
      itemBuilder: (_, i) {
        final b = badges[i];
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: context.lk.border),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(b.$1, style: const TextStyle(fontSize: 32)),
              const SizedBox(height: 6),
              Text(
                b.$2,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    fontSize: 11, fontWeight: FontWeight.w700),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _shareCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.emerald100,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.share2,
              color: AppColors.emerald600, size: 22),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Share your Lakbay year on TikTok or Instagram.',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.emerald600,
                fontSize: 13,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
                horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.emerald600,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'Share',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
