import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/providers/app_state.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  static const _languages = <_Lang>[
    _Lang('en', 'English', 'English (default)', '🇺🇸'),
    _Lang('fil', 'Filipino', 'Wikang Filipino', '🇵🇭'),
    _Lang('tl', 'Tagalog', 'Wikang Tagalog', '🇵🇭'),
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
        title: const Text('Language'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH, 16, AppSpacing.screenH, 32),
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text('APP LANGUAGE',
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                    color: lk.textSecondary)),
          ),
          for (final l in _languages)
            _row(context, l, state.languageCode,
                (code) => state.setLanguageCode(code)),
          const SizedBox(height: AppSpacing.lg),
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: AppColors.emerald100,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
            ),
            child: const Row(
              children: [
                Icon(LucideIcons.info,
                    color: AppColors.emerald600, size: 18),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Lakbay AI replies in friendly Taglish regardless of selected language.',
                    style: TextStyle(
                        fontSize: 12,
                        color: AppColors.emerald600,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, _Lang lang, String current,
      ValueChanged<String> onSelect) {
    final lk = context.lk;
    final selected = lang.code == current;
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
        onTap: () => onSelect(lang.code),
        leading: Text(lang.flag, style: const TextStyle(fontSize: 28)),
        title: Text(lang.name,
            style: const TextStyle(
                fontWeight: FontWeight.w600, fontSize: 15)),
        subtitle: Text(lang.subtitle,
            style: TextStyle(color: lk.textSecondary, fontSize: 12)),
        trailing: selected
            ? const Icon(LucideIcons.check, color: AppColors.emerald600)
            : null,
      ),
    );
  }
}

class _Lang {
  final String code;
  final String name;
  final String subtitle;
  final String flag;
  const _Lang(this.code, this.name, this.subtitle, this.flag);
}
