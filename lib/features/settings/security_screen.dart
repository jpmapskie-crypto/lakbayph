import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

class SecurityScreen extends StatefulWidget {
  const SecurityScreen({super.key});

  @override
  State<SecurityScreen> createState() => _SecurityScreenState();
}

class _SecurityScreenState extends State<SecurityScreen> {
  bool _biometric = false;
  bool _passcode = false;
  bool _twoFactor = false;
  bool _hideSensitive = true;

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
        title: const Text('Security'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH, 8, AppSpacing.screenH, 32),
        children: [
          _section('Sign-in'),
          _toggle(LucideIcons.fingerprint, 'Biometric login',
              'Use fingerprint or Face ID', _biometric,
              (v) => setState(() => _biometric = v)),
          _toggle(LucideIcons.lock, 'App passcode',
              'Require a 6-digit PIN to open the app', _passcode,
              (v) => setState(() => _passcode = v)),
          _toggle(LucideIcons.shieldCheck, 'Two-factor authentication',
              'Extra security for your account', _twoFactor,
              (v) => setState(() => _twoFactor = v)),
          const SizedBox(height: AppSpacing.lg),
          _section('Privacy'),
          _toggle(LucideIcons.eyeOff, 'Hide sensitive content',
              'Mask saved trips and addresses on lock screen', _hideSensitive,
              (v) => setState(() => _hideSensitive = v)),
          const SizedBox(height: AppSpacing.lg),
          _section('Account actions'),
          _action(LucideIcons.key, 'Change password',
              'Update your account password'),
          _action(LucideIcons.smartphone, 'Active sessions',
              'View devices currently signed in'),
          _action(LucideIcons.logOut, 'Sign out of all devices',
              'Remotely sign out everywhere',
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
