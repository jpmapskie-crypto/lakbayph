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

class CrFinderScreen extends StatefulWidget {
  const CrFinderScreen({super.key});

  @override
  State<CrFinderScreen> createState() => _CrFinderScreenState();
}

class _CrFinderScreenState extends State<CrFinderScreen> {
  final _sorts = const ['Nearest', 'Cleanest', 'Free', '24/7', 'PWD-friendly'];
  int _sortIndex = 0;

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final places = context.watch<PlacesStore>().byCategory(PlaceCategory.cr);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
        title: const Text('CR Finder'),
        actions: [
          IconButton(
            icon: const Icon(LucideIcons.mapPin),
            onPressed: () => context.go('/map'),
          ),
        ],
      ),
      body: Column(
        children: [
          // Hero
          Padding(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenH,
              0,
              AppSpacing.screenH,
              AppSpacing.lg,
            ),
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                gradient: AppColors.brandGradient,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
              child: Row(
                children: [
                  Container(
                    width: 52,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.wc_rounded,
                        color: Colors.white, size: 26),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Clean CRs near you',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '8 verified within 1 km · updated 2h ago',
                          style:
                              TextStyle(color: Colors.white70, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Sort tabs
          SizedBox(
            height: 38,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenH),
              itemCount: _sorts.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final selected = i == _sortIndex;
                return GestureDetector(
                  onTap: () => setState(() => _sortIndex = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.emerald600
                          : Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: selected ? AppColors.emerald600 : lk.border,
                      ),
                    ),
                    child: Text(
                      _sorts[i],
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: selected ? Colors.white : null,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenH,
                AppSpacing.sm,
                AppSpacing.screenH,
                100,
              ),
              itemCount: places.length,
              separatorBuilder: (_, __) =>
                  const SizedBox(height: AppSpacing.md),
              itemBuilder: (_, i) => _CrCard(place: places[i])
                  .animate()
                  .fadeIn(delay: (60 * i).ms, duration: 350.ms)
                  .moveY(begin: 6, end: 0, curve: Curves.easeOutCubic),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.emerald600,
        foregroundColor: Colors.white,
        onPressed: () {},
        icon: const Icon(LucideIcons.plus),
        label: const Text('Report a CR'),
      ),
    );
  }
}

class _CrCard extends StatelessWidget {
  final Place place;
  const _CrCard({required this.place});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return GestureDetector(
      onTap: () => context.push('/place/${place.id}'),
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
            Row(
              children: [
                PlaceThumbnail(place: place, size: 64, emojiSize: 30),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        place.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${(place.distanceMeters / 1000).toStringAsFixed(1)} km · ${place.openHours}',
                        style: TextStyle(
                            fontSize: 12, color: lk.textSecondary),
                      ),
                    ],
                  ),
                ),
                ComfortScorePill(score: place.comfortScore),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: place.tags.map((t) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.emerald100,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    t,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.emerald600,
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
