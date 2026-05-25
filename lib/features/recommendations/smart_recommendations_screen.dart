import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/state/places_store.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/comfort_score_pill.dart';
import '../../core/widgets/place_thumbnail.dart';
import '../../data/models/place.dart';

class SmartRecommendationsScreen extends StatelessWidget {
  const SmartRecommendationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final all = context.watch<PlacesStore>().all;
    if (all.isEmpty) {
      return Scaffold(
        backgroundColor: lk.canvas,
        appBar: AppBar(
          leading: IconButton(
            icon: const Icon(LucideIcons.arrowLeft),
            onPressed: () => context.pop(),
          ),
          title: const Text('For You'),
        ),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    return Scaffold(
      backgroundColor: lk.canvas,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
        title: const Text('For You'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH, 8, AppSpacing.screenH, 32),
        children: [
          _aiHero(context),
          const SizedBox(height: AppSpacing.lg),
          _section('Curated for your rainy Sunday'),
          for (var i = 0; i < 3; i++)
            _bigCard(context, all[i + 1], reason: _reasons[i])
                .animate(delay: (i * 80).ms)
                .fadeIn()
                .slideY(begin: 0.1, end: 0),
          const SizedBox(height: AppSpacing.lg),
          _section('Because you love hidden gems'),
          SizedBox(
            height: 220,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              separatorBuilder: (_, __) =>
                  const SizedBox(width: 12),
              itemBuilder: (_, i) =>
                  _miniCard(context, all[(i + 4) % all.length]),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _section('Trending in Manila this week'),
          _trendingTile(context, '🍢', 'Mang Larry\'s Isawan',
              '+212 visits this week', AppColors.warning),
          _trendingTile(context, '☕', 'Sip & Gogh Maginhawa',
              '+148 visits · pet-friendly', AppColors.emerald600),
          _trendingTile(context, '🏛️', 'Intramuros Walking Tour',
              '+98 visits · solo-female friendly', AppColors.sky500),
        ],
      ),
    );
  }

  static const _reasons = [
    'Indoor · clean CR · cozy on rainy days',
    'Open late · 24/7 · safe parking nearby',
    'Mall-based · family-friendly · low traffic at 3 PM',
  ];

  Widget _aiHero(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.sky500.withValues(alpha: 0.12),
            AppColors.emerald500.withValues(alpha: 0.08),
          ],
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.sky500.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              gradient: AppColors.brandGradient,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(LucideIcons.sparkles,
                color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Lakbay AI knows you love…',
                  style: TextStyle(
                    color: context.lk.textSecondary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'cozy cafés · clean CRs · short commutes',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
          const Icon(LucideIcons.settings2, size: 18),
        ],
      ),
    );
  }

  Widget _section(String text) => Padding(
        padding: const EdgeInsets.only(left: 4, bottom: 8, top: 4),
        child: Text(
          text,
          style: const TextStyle(
              fontSize: 15, fontWeight: FontWeight.w800),
        ),
      );

  Widget _bigCard(BuildContext context, dynamic place,
      {required String reason}) {
    final lk = context.lk;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: lk.border),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: () => context.push('/place/${place.id}'),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              PlaceThumbnail(place: place as Place, size: 76, emojiSize: 38, radius: 16),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(place.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14)),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        const Icon(LucideIcons.sparkles,
                            size: 12, color: AppColors.sky500),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            reason,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: 11,
                                color: lk.textSecondary,
                                fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        ComfortScorePill(score: place.comfortScore),
                        const SizedBox(width: 8),
                        Text(
                          '${(place.distanceMeters / 1000).toStringAsFixed(1)} km',
                          style: TextStyle(
                              fontSize: 11, color: lk.textSecondary),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _miniCard(BuildContext context, dynamic place) {
    final lk = context.lk;
    return SizedBox(
      width: 200,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: () => context.push('/place/${place.id}'),
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: lk.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppSpacing.radiusLg)),
                child: PlaceThumbnail(
                  place: place as Place,
                  width: 200,
                  height: 110,
                  emojiSize: 48,
                  radius: 0,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(place.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 13)),
                    const SizedBox(height: 4),
                    ComfortScorePill(score: place.comfortScore),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _trendingTile(BuildContext context, String emoji, String name,
      String trend, Color color) {
    final lk = context.lk;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: lk.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 22))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(trend,
                    style: TextStyle(
                        fontSize: 12,
                        color: color,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          Icon(LucideIcons.trendingUp, color: color, size: 18),
        ],
      ),
    );
  }
}
