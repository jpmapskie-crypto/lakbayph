import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/providers/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

class TextSizeScreen extends StatelessWidget {
  const TextSizeScreen({super.key});

  static const _options = <_SizeOption>[
    _SizeOption('Small', 0.85),
    _SizeOption('Standard', 1.0),
    _SizeOption('Large', 1.15),
    _SizeOption('Extra Large', 1.3),
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final lk = context.lk;
    return Scaffold(
      backgroundColor: lk.canvas,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
        title: const Text('Text Size'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH, 16, AppSpacing.screenH, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
              border: Border.all(color: lk.border),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Preview',
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                        color: AppColors.lightTextSecondary)),
                SizedBox(height: 8),
                Text('Lakbay tayo!',
                    style: TextStyle(
                        fontSize: 22, fontWeight: FontWeight.w700)),
                SizedBox(height: 4),
                Text(
                    'Discover safe parking, clean restrooms, and hidden gems around you.',
                    style: TextStyle(fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text('CHOOSE A SIZE',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                    color: lk.textSecondary)),
          ),
          for (final o in _options)
            _option(context, o, state.textScale, (v) => state.setTextScale(v)),
        ],
      ),
    );
  }

  Widget _option(BuildContext context, _SizeOption o, double current,
      ValueChanged<double> onSelect) {
    final lk = context.lk;
    final selected = (o.scale - current).abs() < 0.01;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
            color: selected ? AppColors.emerald600 : lk.border,
            width: selected ? 2 : 1),
      ),
      child: ListTile(
        onTap: () => onSelect(o.scale),
        title: Text(o.label,
            style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15 * o.scale)),
        trailing: selected
            ? const Icon(LucideIcons.check, color: AppColors.emerald600)
            : null,
      ),
    );
  }
}

class _SizeOption {
  final String label;
  final double scale;
  const _SizeOption(this.label, this.scale);
}
