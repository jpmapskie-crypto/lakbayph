import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

class PrivacyDataScreen extends StatefulWidget {
  const PrivacyDataScreen({super.key});

  @override
  State<PrivacyDataScreen> createState() => _PrivacyDataScreenState();
}

class _PrivacyDataScreenState extends State<PrivacyDataScreen> {
  String _locationPrecision = 'High';
  bool _analytics = true;
  bool _personalized = true;
  bool _crashReports = true;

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
        title: const Text('Privacy & Data'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH, 8, AppSpacing.screenH, 32),
        children: [
          _section('Location'),
          _radioRow('High', 'Most accurate (GPS)'),
          _radioRow('Approximate', 'Within 1 km'),
          _radioRow('Off', 'Disable location'),
          const SizedBox(height: AppSpacing.lg),
          _section('Data sharing'),
          _toggle(LucideIcons.barChart3, 'Usage analytics',
              'Help us improve LakbayPH', _analytics,
              (v) => setState(() => _analytics = v)),
          _toggle(LucideIcons.sparkles, 'Personalized recommendations',
              'Tailor suggestions to your trips', _personalized,
              (v) => setState(() => _personalized = v)),
          _toggle(LucideIcons.bug, 'Crash reports',
              'Send anonymous diagnostics', _crashReports,
              (v) => setState(() => _crashReports = v)),
          const SizedBox(height: AppSpacing.lg),
          _section('Your data'),
          _action(LucideIcons.download, 'Export my data',
              'Download a copy of your information'),
          _action(LucideIcons.trash2, 'Delete account',
              'Permanently remove your account and data',
              danger: true),
        ],
      ),
    );
  }

  Widget _section(String text) => Padding(
        padding: const EdgeInsets.only(left: 4, top: 8, bottom: 8),
        child: Text(text.toUpperCase(),
            style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
                color: AppColors.lightTextSecondary)),
      );

  Widget _radioRow(String value, String subtitle) {
    final lk = context.lk;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: lk.border),
      ),
      child: RadioListTile<String>(
        title: Text(value,
            style:
                const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
        subtitle: Text(subtitle,
            style: TextStyle(color: lk.textSecondary, fontSize: 12)),
        value: value,
        groupValue: _locationPrecision,
        activeColor: AppColors.emerald600,
        onChanged: (v) => setState(() => _locationPrecision = v ?? 'High'),
      ),
    );
  }

  Widget _toggle(IconData icon, String title, String subtitle, bool value,
      ValueChanged<bool> onChanged) {
    final lk = context.lk;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: lk.border),
      ),
      child: SwitchListTile.adaptive(
        secondary: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
              color: AppColors.emerald100,
              borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: AppColors.emerald600, size: 18),
        ),
        title: Text(title,
            style:
                const TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
        subtitle: Text(subtitle,
            style: TextStyle(color: lk.textSecondary, fontSize: 12)),
        value: value,
        activeColor: AppColors.emerald600,
        onChanged: onChanged,
      ),
    );
  }

  Widget _action(IconData icon, String title, String subtitle,
      {bool danger = false}) {
    final lk = context.lk;
    final color = danger ? AppColors.danger : AppColors.emerald600;
    final bg = danger
        ? AppColors.danger.withValues(alpha: 0.1)
        : AppColors.emerald100;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: lk.border),
      ),
      child: ListTile(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text('$title requested'),
            behavior: SnackBarBehavior.floating,
          ));
        },
        leading: Container(
          width: 36,
          height: 36,
          decoration:
              BoxDecoration(color: bg, borderRadius: BorderRadius.circular(10)),
          child: Icon(icon, color: color, size: 18),
        ),
        title: Text(title,
            style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: danger ? AppColors.danger : null)),
        subtitle: Text(subtitle,
            style: TextStyle(color: lk.textSecondary, fontSize: 12)),
        trailing: const Icon(LucideIcons.chevronRight, size: 18),
      ),
    );
  }
}
