import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/state/places_store.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/category_chip.dart';
import '../../core/widgets/comfort_score_pill.dart';
import '../../core/widgets/place_thumbnail.dart';
import '../../core/widgets/section_header.dart';
import '../../data/models/place.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final places = context.watch<PlacesStore>().all;
    final featured = places
        .where((p) => p.comfortScore >= 9.0)
        .toList()
      ..sort((a, b) => b.comfortScore.compareTo(a.comfortScore));
    final nearby = places.take(4).toList();

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.only(bottom: 120),
          children: [
            // Greeting
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenH,
                AppSpacing.sm,
                AppSpacing.screenH,
                AppSpacing.md,
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      gradient: AppColors.brandGradient,
                      shape: BoxShape.circle,
                    ),
                    child: const Center(
                      child: Text(
                        'M',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Magandang umaga 👋',
                          style: TextStyle(
                            fontSize: 13,
                            color: lk.textSecondary,
                          ),
                        ),
                        const Text(
                          'Maria',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            letterSpacing: -0.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _CircleIconBtn(
                    icon: LucideIcons.bell,
                    badge: true,
                    onTap: () => context.push('/notifications'),
                  ),
                ],
              ),
            ),
            // Floating search
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.screenH,
              ),
              child: GestureDetector(
                onTap: () => context.go('/map'),
                child: Container(
                  height: 56,
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusPill),
                    border: Border.all(color: lk.border),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Icon(LucideIcons.search, color: lk.textSecondary),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Saan ka papunta?',
                          style: TextStyle(
                            color: lk.textSecondary,
                            fontSize: 15,
                          ),
                        ),
                      ),
                      Container(
                        width: 36,
                        height: 36,
                        decoration: const BoxDecoration(
                          gradient: AppColors.brandGradient,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          LucideIcons.mic,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            // Quick action chips
            SizedBox(
              height: 44,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenH,
                ),
                children: [
                  CategoryChip(
                    icon: Icons.wc_rounded,
                    label: 'CR Finder',
                    selected: true,
                    onTap: () => context.push('/cr-finder'),
                  ),
                  const SizedBox(width: 8),
                  CategoryChip(
                    icon: LucideIcons.utensils,
                    label: 'Food',
                    onTap: () => context.push('/nearby'),
                  ),
                  const SizedBox(width: 8),
                  CategoryChip(
                    icon: LucideIcons.fuel,
                    label: 'Gas',
                    onTap: () => context.push('/nearby'),
                  ),
                  const SizedBox(width: 8),
                  CategoryChip(
                    icon: LucideIcons.banknote,
                    label: 'ATM',
                    onTap: () => context.push('/nearby'),
                  ),
                  const SizedBox(width: 8),
                  CategoryChip(
                    icon: LucideIcons.parkingCircle,
                    label: 'Parking',
                    onTap: () => context.push('/nearby'),
                  ),
                  const SizedBox(width: 8),
                  CategoryChip(
                    icon: LucideIcons.batteryCharging,
                    label: 'EV',
                    onTap: () => context.push('/nearby'),
                  ),
                ],
              ),
            ),
            // Continue trip card
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenH,
                AppSpacing.xl,
                AppSpacing.screenH,
                0,
              ),
              child: _ContinueTripCard(
                onTap: () => context.go('/trips'),
              ),
            ),
            // Featured Comfort Score spotlight
            SectionHeader(
              title: 'Comfort Score spotlight',
              actionLabel: 'See all',
              onAction: () => context.push('/cr-finder'),
            ),
            SizedBox(
              height: 230,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenH,
                ),
                itemBuilder: (_, i) => _FeaturedCard(place: featured[i]),
                separatorBuilder: (_, __) => const SizedBox(width: 14),
                itemCount: featured.length,
              ),
            ),
            // Suggested for you
            const SectionHeader(title: 'Suggested for you'),
            ...nearby.asMap().entries.map(
                  (e) => Padding(
                    padding: const EdgeInsets.fromLTRB(
                      AppSpacing.screenH,
                      0,
                      AppSpacing.screenH,
                      AppSpacing.md,
                    ),
                    child: _PlaceRowCard(
                      place: e.value,
                      onTap: () => context.push('/place/${e.value.id}'),
                    )
                        .animate()
                        .fadeIn(delay: (60 * e.key).ms, duration: 400.ms)
                        .moveY(begin: 8, end: 0, curve: Curves.easeOutCubic),
                  ),
                ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _CircleIconBtn extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final bool badge;
  const _CircleIconBtn({required this.icon, this.onTap, this.badge = false});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              shape: BoxShape.circle,
              border: Border.all(color: lk.border),
            ),
            child: Icon(icon, size: 20),
          ),
          if (badge)
            Positioned(
              top: 8,
              right: 10,
              child: Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: AppColors.danger,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Theme.of(context).colorScheme.surface,
                    width: 2,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ContinueTripCard extends StatelessWidget {
  final VoidCallback onTap;
  const _ContinueTripCard({required this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          gradient: AppColors.brandGradient,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          boxShadow: [
            BoxShadow(
              color: AppColors.emerald600.withValues(alpha: 0.3),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Center(
                child: Text('🚇', style: TextStyle(fontSize: 28)),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Continue your trip',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.3,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Cubao → Ayala',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    '42% complete · 18 min left',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const Icon(LucideIcons.arrowRight, color: Colors.white),
          ],
        ),
      ),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final Place place;
  const _FeaturedCard({required this.place});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/place/${place.id}'),
      child: Container(
        width: 220,
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: context.lk.border),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                PlaceThumbnail(place: place, size: 56, emojiSize: 28),
                const Spacer(),
                ComfortScorePill(score: place.comfortScore),
              ],
            ),
            const Spacer(),
            Text(
              place.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 4),
            Text(
              '${(place.distanceMeters / 1000).toStringAsFixed(1)} km · ${place.openHours}',
              style: TextStyle(fontSize: 12, color: context.lk.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _PlaceRowCard extends StatelessWidget {
  final Place place;
  final VoidCallback onTap;
  const _PlaceRowCard({required this.place, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: lk.border),
        ),
        child: Row(
          children: [
            PlaceThumbnail(place: place, size: 64, emojiSize: 32),
            const SizedBox(width: AppSpacing.md),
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
                    '${place.category.label} · ${(place.distanceMeters / 1000).toStringAsFixed(1)} km',
                    style:
                        TextStyle(fontSize: 12, color: lk.textSecondary),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 6,
                    children: place.tags.take(2).map((t) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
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
            ComfortScorePill(score: place.comfortScore),
          ],
        ),
      ),
    );
  }
}
