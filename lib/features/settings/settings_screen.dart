import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/providers/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH, 8, AppSpacing.screenH, 32),
        children: [
          _section('Account'),
          _row(context,
              icon: LucideIcons.user,
              title: 'Profile information',
              subtitle: 'Maria Santos · maria@email.com',
              onTap: () => context.push('/settings/personal')),
          _row(context,
              icon: LucideIcons.shield,
              title: 'Privacy & data',
              subtitle: 'Location precision, analytics, data export',
              onTap: () => context.push('/settings/privacy')),
          _row(context,
              icon: LucideIcons.lock,
              title: 'Security',
              subtitle: 'Passcode, biometric login',
              onTap: () => context.push('/settings/security')),
          const SizedBox(height: AppSpacing.lg),
          _section('Appearance'),
          _toggleRow(
            context,
            icon: LucideIcons.moon,
            title: 'Dark mode',
            value: state.themeMode == ThemeMode.dark,
            onChanged: (v) => state.setThemeMode(
              v ? ThemeMode.dark : ThemeMode.light,
            ),
          ),
          _row(context,
              icon: LucideIcons.type,
              title: 'Text size',
              subtitle: _textScaleLabel(state.textScale),
              onTap: () => context.push('/settings/text-size')),
          _row(context,
              icon: LucideIcons.languages,
              title: 'Language',
              subtitle: _languageLabel(state.languageCode),
              onTap: () => context.push('/settings/language')),
          const SizedBox(height: AppSpacing.lg),
          _section('Travel & maps'),
          _toggleRow(
            context,
            icon: LucideIcons.wifiOff,
            title: 'Offline mode',
            value: state.offlineMode,
            onChanged: (v) => state.setOfflineMode(v),
          ),
          _row(context,
              icon: LucideIcons.map,
              title: 'Map style',
              subtitle: 'Lakbay Standard'),
          _row(context,
              icon: LucideIcons.compass,
              title: 'Default transport',
              subtitle: 'Mixed (commute + ride)'),
          _row(context,
              icon: LucideIcons.cloudRain,
              title: 'Flood alerts',
              subtitle: 'PAGASA + NOAH + community'),
          const SizedBox(height: AppSpacing.lg),
          _section('AI & personalization'),
          _row(context,
              icon: LucideIcons.sparkles,
              title: 'Lakbay AI memory',
              subtitle: 'Manage what the assistant remembers'),
          _row(context,
              icon: LucideIcons.heart,
              title: 'Comfort preferences',
              subtitle: 'Cleanliness · safety · accessibility · value'),
          const SizedBox(height: AppSpacing.lg),
          _section('Notifications'),
          _row(context,
              icon: LucideIcons.bell,
              title: 'Push notifications',
              subtitle: 'Alerts, trips, community'),
          const SizedBox(height: AppSpacing.lg),
          _section('Subscription'),
          _row(context,
              icon: LucideIcons.crown,
              title: 'Lakbay+',
              subtitle: 'Upgrade for unlimited AI & offline packs',
              onTap: () => context.push('/premium')),
          const SizedBox(height: AppSpacing.lg),
          _section('About'),
          _row(context,
              icon: LucideIcons.info,
              title: 'About LakbayPH',
              subtitle: 'Version 1.0.0 (1)',
              onTap: () => context.push('/settings/about')),
          _row(context,
              icon: LucideIcons.fileText,
              title: 'Terms of Service'),
          _row(context,
              icon: LucideIcons.shieldCheck,
              title: 'Privacy Policy'),
          const SizedBox(height: AppSpacing.lg),
          Center(
            child: TextButton(
              onPressed: () {},
              child: Text(
                'Sign out',
                style: TextStyle(
                  color: AppColors.danger,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _textScaleLabel(double s) {
    if ((s - 0.85).abs() < 0.01) return 'Small';
    if ((s - 1.15).abs() < 0.01) return 'Large';
    if ((s - 1.3).abs() < 0.01) return 'Extra Large';
    return 'Standard';
  }

  String _languageLabel(String code) {
    switch (code) {
      case 'fil':
        return 'Filipino';
      case 'tl':
        return 'Tagalog';
      default:
        return 'English';
    }
  }

  Widget _section(String text) => Padding(
        padding: const EdgeInsets.only(left: 4, top: 8, bottom: 8),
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

  Widget _row(BuildContext context,
      {required IconData icon,
      required String title,
      String? subtitle,
      VoidCallback? onTap}) {
    final lk = context.lk;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: lk.border),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: AppColors.emerald100,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.emerald600, size: 18),
        ),
        title: Text(title,
            style:
                const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
        subtitle: subtitle == null
            ? null
            : Text(subtitle,
                style:
                    TextStyle(color: lk.textSecondary, fontSize: 12)),
        trailing: const Icon(LucideIcons.chevronRight, size: 18),
      ),
    );
  }

  Widget _toggleRow(BuildContext context,
      {required IconData icon,
      required String title,
      required bool value,
      required ValueChanged<bool> onChanged}) {
    final lk = context.lk;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding:
          const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
            child: Icon(icon, color: AppColors.emerald600, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title,
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.w600)),
          ),
          Switch.adaptive(
            value: value,
            activeColor: AppColors.emerald600,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }
}
