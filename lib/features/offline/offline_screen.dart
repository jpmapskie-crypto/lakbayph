import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/providers/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/gradient_button.dart';

class OfflineScreen extends StatelessWidget {
  const OfflineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final state = context.watch<AppState>();
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
        title: const Text('Offline mode'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenH,
          AppSpacing.md,
          AppSpacing.screenH,
          AppSpacing.xl3,
        ),
        children: [
          // Status banner
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: state.offlineMode
                  ? AppColors.warning.withValues(alpha: 0.14)
                  : AppColors.emerald100,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: state.offlineMode
                        ? AppColors.warning
                        : AppColors.emerald600,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    state.offlineMode
                        ? LucideIcons.wifiOff
                        : LucideIcons.wifi,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.offlineMode ? 'Offline mode ON' : 'Connected',
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        state.offlineMode
                            ? 'Using cached maps and places only.'
                            : 'Live data + AI assistant available.',
                        style: TextStyle(
                            fontSize: 12, color: lk.textSecondary),
                      ),
                    ],
                  ),
                ),
                Switch.adaptive(
                  value: state.offlineMode,
                  activeColor: AppColors.emerald600,
                  onChanged: state.setOfflineMode,
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          Text('Downloaded regions',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.md),
          _RegionTile(
            name: 'Metro Manila',
            size: '128 MB',
            updated: '2 days ago',
            progress: 1.0,
          ),
          _RegionTile(
            name: 'Tagaytay – Batangas',
            size: '64 MB',
            updated: '6 days ago',
            progress: 1.0,
          ),
          _RegionTile(
            name: 'Baguio – Benguet',
            size: '— MB',
            updated: 'Not downloaded',
            progress: 0.0,
          ),
          const SizedBox(height: AppSpacing.lg),
          GradientButton(
            label: 'Download current region',
            icon: LucideIcons.download,
            onPressed: () {},
          ),
          const SizedBox(height: AppSpacing.xl),
          Container(
            padding: const EdgeInsets.all(AppSpacing.md),
            decoration: BoxDecoration(
              color: AppColors.emerald100,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Row(
              children: [
                Icon(LucideIcons.cloudRain,
                    color: AppColors.emerald600, size: 18),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Tip: pre-download your region before bagyo season — CRs, gas, and routes will work offline.',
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
    );
  }
}

class _RegionTile extends StatelessWidget {
  final String name;
  final String size;
  final String updated;
  final double progress;
  const _RegionTile({
    required this.name,
    required this.size,
    required this.updated,
    required this.progress,
  });
  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: lk.border),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 40,
            height: 40,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(
                  value: progress == 0 ? null : progress,
                  strokeWidth: 3,
                  color: AppColors.emerald600,
                  backgroundColor: lk.border,
                ),
                Icon(
                  progress == 1.0
                      ? LucideIcons.check
                      : LucideIcons.download,
                  size: 16,
                  color: AppColors.emerald600,
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w600)),
                Text('$size · $updated',
                    style: TextStyle(
                        fontSize: 12, color: lk.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
