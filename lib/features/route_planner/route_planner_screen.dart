import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/category_chip.dart';
import '../../core/widgets/comfort_score_pill.dart';
import '../../core/widgets/gradient_button.dart';

class RoutePlannerScreen extends StatefulWidget {
  const RoutePlannerScreen({super.key});

  @override
  State<RoutePlannerScreen> createState() => _RoutePlannerScreenState();
}

class _RoutePlannerScreenState extends State<RoutePlannerScreen> {
  int _modeIndex = 0;
  final _modes = const [
    ('Drive', LucideIcons.car),
    ('Commute', LucideIcons.bus),
    ('Walk', LucideIcons.footprints),
    ('Bike', LucideIcons.bike),
  ];

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
        title: const Text('Plan your lakbay'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenH,
          AppSpacing.sm,
          AppSpacing.screenH,
          140,
        ),
        children: [
          // From / To inputs
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: lk.border),
            ),
            child: Column(
              children: [
                _LocInput(
                  icon: LucideIcons.circle,
                  iconColor: AppColors.emerald600,
                  label: 'From',
                  value: 'Cubao, Quezon City',
                ),
                Divider(color: lk.border, height: 20),
                _LocInput(
                  icon: LucideIcons.mapPin,
                  iconColor: AppColors.danger,
                  label: 'To',
                  value: 'Tagaytay City',
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          // Mode pills
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _modes.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) => CategoryChip(
                icon: _modes[i].$2,
                label: _modes[i].$1,
                selected: _modeIndex == i,
                onTap: () => setState(() => _modeIndex = i),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text('Travel timeline', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.md),
          _Timeline(),
          const SizedBox(height: AppSpacing.xl),
          // Cost card
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: lk.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Estimated trip cost',
                  style: TextStyle(color: lk.textSecondary, fontSize: 12),
                ),
                const SizedBox(height: 6),
                const Text(
                  '₱1,820',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    letterSpacing: -0.6,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _Stat(label: 'Fuel', value: '₱1,200'),
                    _Stat(label: 'Toll', value: '₱420'),
                    _Stat(label: 'Stops', value: '₱200'),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.emerald100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(LucideIcons.sparkles,
                          color: AppColors.emerald600, size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'AI tip: leave by 6:30 AM to avoid SLEX traffic.',
                          style: TextStyle(
                            color: AppColors.emerald600,
                            fontWeight: FontWeight.w600,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.only(left: AppSpacing.lg, right: AppSpacing.lg),
        child: GradientButton(
          label: 'Start trip',
          icon: LucideIcons.navigation,
          onPressed: () => context.go('/map'),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}

class _LocInput extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final String value;
  const _LocInput({
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.value,
  });
  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 18),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style:
                      TextStyle(color: lk.textSecondary, fontSize: 11)),
              const SizedBox(height: 2),
              Text(
                value,
                style: Theme.of(context).textTheme.titleMedium,
              ),
            ],
          ),
        ),
        Icon(LucideIcons.chevronRight, size: 18, color: lk.textSecondary),
      ],
    );
  }
}

class _Stat extends StatelessWidget {
  final String label;
  final String value;
  const _Stat({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label,
              style: TextStyle(
                  color: context.lk.textSecondary, fontSize: 11)),
          const SizedBox(height: 2),
          Text(value,
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  final _items = const [
    ('Cubao Origin', 'Now', '🏁', null),
    ('Shell Select — EDSA', '20 min · gas + clean CR', '⛽', 8.9),
    ('Mahogany Market — bulalo', '1h 20m · highly rated', '🍲', 8.6),
    ('Tagaytay Picnic Grove', 'Arrive 9:15 AM', '🌋', 9.1),
  ];
  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Column(
      children: List.generate(_items.length, (i) {
        final it = _items[i];
        final last = i == _items.length - 1;
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.emerald100,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.emerald600.withValues(alpha: 0.4),
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child:
                          Text(it.$3, style: const TextStyle(fontSize: 18)),
                    ),
                  ),
                  if (!last)
                    Expanded(
                      child: Container(
                        width: 2,
                        margin: const EdgeInsets.symmetric(vertical: 4),
                        color: lk.border,
                      ),
                    ),
                ],
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Container(
                  margin: EdgeInsets.only(bottom: last ? 0 : 14),
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusMd),
                    border: Border.all(color: lk.border),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(it.$1,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium),
                            const SizedBox(height: 2),
                            Text(it.$2,
                                style: TextStyle(
                                    fontSize: 12,
                                    color: lk.textSecondary)),
                          ],
                        ),
                      ),
                      if (it.$4 != null) ComfortScorePill(score: it.$4!),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
