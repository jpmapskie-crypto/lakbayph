import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/providers/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final state = context.watch<AppState>();
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH,
            AppSpacing.sm,
            AppSpacing.screenH,
            120,
          ),
          children: [
            // Header
            Row(
              children: [
                Container(
                  width: 72,
                  height: 72,
                  decoration: const BoxDecoration(
                    gradient: AppColors.brandGradient,
                    shape: BoxShape.circle,
                  ),
                  child: const Center(
                    child: Text('M',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 30,
                            fontWeight: FontWeight.w700)),
                  ),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Maria Santos',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.emerald100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'LakbayPH Explorer · Lv. 4',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.emerald600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            // Stats
            Row(
              children: const [
                _StatTile(label: 'Trips', value: '12'),
                SizedBox(width: 12),
                _StatTile(label: 'Reviews', value: '38'),
                SizedBox(width: 12),
                _StatTile(label: 'Saved', value: '64'),
              ],
            ),
            const SizedBox(height: AppSpacing.xl),
            _SectionLabel('Preferences'),
            _SettingRow(
              icon: LucideIcons.moon,
              label: 'Dark mode',
              trailing: Switch.adaptive(
                value: state.themeMode == ThemeMode.dark,
                activeColor: AppColors.emerald600,
                onChanged: (v) => state.setThemeMode(
                  v ? ThemeMode.dark : ThemeMode.light,
                ),
              ),
            ),
            _SettingRow(
              icon: LucideIcons.wifiOff,
              label: 'Offline mode',
              trailing: const Icon(LucideIcons.chevronRight, size: 18),
              onTap: () => context.push('/offline'),
            ),
            _SettingRow(
              icon: LucideIcons.bell,
              label: 'Notifications',
              trailing: const Icon(LucideIcons.chevronRight, size: 18),
              onTap: () => context.push('/notifications'),
            ),
            _SettingRow(
              icon: LucideIcons.settings,
              label: 'Settings',
              trailing: const Icon(LucideIcons.chevronRight, size: 18),
              onTap: () => context.push('/settings'),
            ),
            const SizedBox(height: AppSpacing.lg),
            _SectionLabel('Discover'),
            _SettingRow(
              icon: LucideIcons.sparkles,
              label: 'For You · smart recommendations',
              trailing: const Icon(LucideIcons.chevronRight, size: 18),
              onTap: () => context.push('/recommendations'),
            ),
            _SettingRow(
              icon: LucideIcons.calendar,
              label: 'Travel timeline',
              trailing: const Icon(LucideIcons.chevronRight, size: 18),
              onTap: () => context.push('/timeline'),
            ),
            _SettingRow(
              icon: LucideIcons.cloudRain,
              label: 'Flood alerts',
              trailing: const Icon(LucideIcons.chevronRight, size: 18),
              onTap: () => context.push('/flood'),
            ),
            _SettingRow(
              icon: LucideIcons.crown,
              label: 'Lakbay+ subscription',
              trailing: const Icon(LucideIcons.chevronRight, size: 18),
              onTap: () => context.push('/premium'),
            ),
            const SizedBox(height: AppSpacing.lg),
            _SectionLabel('Community'),
            _SettingRow(
              icon: LucideIcons.messageSquare,
              label: 'Community reviews',
              trailing: const Icon(LucideIcons.chevronRight, size: 18),
              onTap: () => context.push('/reviews'),
            ),
            _SettingRow(
              icon: Icons.wc_rounded,
              label: 'CR Finder',
              trailing: const Icon(LucideIcons.chevronRight, size: 18),
              onTap: () => context.push('/cr-finder'),
            ),
            _SettingRow(
              icon: LucideIcons.compass,
              label: 'Nearby essentials',
              trailing: const Icon(LucideIcons.chevronRight, size: 18),
              onTap: () => context.push('/nearby'),
            ),
            const SizedBox(height: AppSpacing.lg),
            _SectionLabel('About'),
            _SettingRow(
              icon: LucideIcons.info,
              label: 'About LakbayPH',
              trailing: Text('v1.0.0',
                  style: TextStyle(
                      color: lk.textSecondary, fontSize: 12)),
              onTap: () => context.push('/settings/about'),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  final String label;
  final String value;
  const _StatTile({required this.label, required this.value});
  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: lk.border),
        ),
        child: Column(
          children: [
            Text(value,
                style: const TextStyle(
                    fontSize: 24, fontWeight: FontWeight.w700)),
            const SizedBox(height: 2),
            Text(label,
                style: TextStyle(
                    fontSize: 12, color: lk.textSecondary)),
          ],
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        text.toUpperCase(),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
          color: context.lk.textSecondary,
        ),
      ),
    );
  }
}

class _SettingRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final Widget? trailing;
  final VoidCallback? onTap;
  const _SettingRow({
    required this.icon,
    required this.label,
    this.trailing,
    this.onTap,
  });
  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(
            horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(color: lk.border),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.emerald100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 18, color: AppColors.emerald600),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(label,
                  style: const TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w600)),
            ),
            if (trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}
