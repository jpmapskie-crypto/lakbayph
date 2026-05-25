import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/state/trips_store.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/empty_state.dart';
import '../../data/models/trip.dart';

class SavedTripsScreen extends StatefulWidget {
  const SavedTripsScreen({super.key});

  @override
  State<SavedTripsScreen> createState() => _SavedTripsScreenState();
}

class _SavedTripsScreenState extends State<SavedTripsScreen> {
  int _segment = 0;
  final _segments = const ['Upcoming', 'Ongoing', 'Past'];
  TripStatus get _status =>
      [TripStatus.upcoming, TripStatus.ongoing, TripStatus.past][_segment];

  @override
  Widget build(BuildContext context) {
    final trips = context.watch<TripsStore>().byStatus(_status);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenH,
                AppSpacing.sm,
                AppSpacing.screenH,
                AppSpacing.md,
              ),
              child: Row(
                children: [
                  Text(
                    'Saved trips',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(LucideIcons.plus),
                    onPressed: () => context.push('/route-planner'),
                  ),
                ],
              ),
            ),
            // Segmented
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.screenH),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: List.generate(_segments.length, (i) {
                    final selected = i == _segment;
                    return Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _segment = i),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: selected
                                ? Theme.of(context).colorScheme.surface
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: selected
                                ? [
                                    BoxShadow(
                                      color: Colors.black
                                          .withValues(alpha: 0.06),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    )
                                  ]
                                : null,
                          ),
                          alignment: Alignment.center,
                          child: Text(
                            _segments[i],
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight:
                                  selected ? FontWeight.w700 : FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Expanded(
              child: trips.isEmpty
                  ? const EmptyState(
                      icon: LucideIcons.mapPin,
                      title: 'No trips here yet',
                      message:
                          'Plan your first lakbay — we\'ll suggest stops along the way.',
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(
                        AppSpacing.screenH,
                        AppSpacing.sm,
                        AppSpacing.screenH,
                        140,
                      ),
                      itemCount: trips.length,
                      separatorBuilder: (_, __) =>
                          const SizedBox(height: AppSpacing.md),
                      itemBuilder: (_, i) => _TripCard(trip: trips[i]),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TripCard extends StatelessWidget {
  final Trip trip;
  const _TripCard({required this.trip});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final dateFmt = DateFormat('MMM d');
    final dateRange = trip.endAt == null
        ? dateFmt.format(trip.startAt)
        : '${dateFmt.format(trip.startAt)} – ${dateFmt.format(trip.endAt!)}';

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: lk.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 140,
            decoration: BoxDecoration(
              gradient: AppColors.brandGradient,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppSpacing.radiusLg),
              ),
            ),
            child: Center(
              child: Text(trip.coverEmoji,
                  style: const TextStyle(fontSize: 64)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(trip.title,
                    style: Theme.of(context).textTheme.titleLarge),
                const SizedBox(height: 4),
                Text(
                  '${trip.originLabel} → ${trip.destinationLabel}  ·  $dateRange',
                  style:
                      TextStyle(fontSize: 13, color: lk.textSecondary),
                ),
                const SizedBox(height: AppSpacing.md),
                if (trip.status == TripStatus.ongoing) ...[
                  Stack(
                    children: [
                      Container(
                        height: 8,
                        decoration: BoxDecoration(
                          color: lk.border,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                      FractionallySizedBox(
                        widthFactor: trip.progress,
                        child: Container(
                          height: 8,
                          decoration: BoxDecoration(
                            gradient: AppColors.brandGradient,
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${(trip.progress * 100).toInt()}% complete',
                    style: TextStyle(
                        fontSize: 12, color: lk.textSecondary),
                  ),
                ] else
                  Row(
                    children: [
                      _Pill(
                        label: trip.mode.name.toUpperCase(),
                        color: AppColors.emerald600,
                      ),
                      const SizedBox(width: 6),
                      _Pill(
                        label: '₱${trip.estimatedCostPhp.toInt()}',
                        color: AppColors.sky500,
                      ),
                      const SizedBox(width: 6),
                      _Pill(
                        label: '${trip.stops.length} stops',
                        color: lk.textSecondary,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  final String label;
  final Color color;
  const _Pill({required this.label, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        label,
        style: TextStyle(
            color: color, fontWeight: FontWeight.w700, fontSize: 11),
      ),
    );
  }
}
