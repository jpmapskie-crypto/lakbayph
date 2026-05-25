import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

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
        title: const Text('About LakbayPH'),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH, 16, AppSpacing.screenH, 32),
        children: [
          // Logo + name
          Center(
            child: Column(
              children: [
                Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    gradient: AppColors.brandGradient,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color:
                            AppColors.emerald600.withValues(alpha: 0.35),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text('🇵🇭', style: TextStyle(fontSize: 48)),
                  ),
                ),
                const SizedBox(height: 16),
                const Text('LakbayPH',
                    style: TextStyle(
                        fontSize: 26, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text('Version 1.0.0 (build 1)',
                    style: TextStyle(
                        color: lk.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          // Tagline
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
                Text('Your Filipino-first travel companion',
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700)),
                SizedBox(height: 8),
                Text(
                  'LakbayPH helps you discover safe parking, clean restrooms, hidden food gems, and family-friendly places across the Philippines. From Metro Manila traffic to provincial road trips, lakbay tayo with confidence.',
                  style: TextStyle(fontSize: 13, height: 1.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          _section('What\'s included'),
          _bullet('🤖', 'Lakbay AI travel assistant (Taglish)'),
          _bullet('🚻', 'CR Finder — clean restrooms nearby'),
          _bullet('🌊', 'Real-time flood alerts (PAGASA + NOAH)'),
          _bullet('🗺️', 'Offline maps for downloaded regions'),
          _bullet('☕', 'Coffee shops, food, and date spots'),
          _bullet('🏆', 'Travel timeline & badges'),
          const SizedBox(height: AppSpacing.lg),
          _section('Legal & support'),
          _link(context, LucideIcons.fileText, 'Terms of Service',
              'https://lakbayph.app/terms'),
          _link(context, LucideIcons.shieldCheck, 'Privacy Policy',
              'https://lakbayph.app/privacy'),
          _link(context, LucideIcons.mail, 'Contact support',
              'mailto:support@lakbayph.app'),
          _link(context, LucideIcons.globe, 'Visit our website',
              'https://lakbayph.app'),
          const SizedBox(height: AppSpacing.xl),
          Center(
            child: Text(
              'Made with ❤️ in the Philippines',
              style: TextStyle(
                  color: lk.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 8),
          Center(
            child: Text(
              '© 2026 LakbayPH. All rights reserved.',
              style: TextStyle(color: lk.textSecondary, fontSize: 11),
            ),
          ),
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

  Widget _bullet(String emoji, String text) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 12),
            Expanded(
                child: Text(text,
                    style: const TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w500))),
          ],
        ),
      );

  Widget _link(BuildContext context, IconData icon, String title, String url) {
    final lk = context.lk;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: lk.border),
      ),
      child: ListTile(
        onTap: () async {
          final uri = Uri.parse(url);
          try {
            await launchUrl(uri, mode: LaunchMode.externalApplication);
          } catch (_) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text('Could not open $url'),
                behavior: SnackBarBehavior.floating,
              ));
            }
          }
        },
        leading: Container(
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
        trailing: const Icon(LucideIcons.externalLink, size: 16),
      ),
    );
  }
}
