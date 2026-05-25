import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

class PremiumScreen extends StatefulWidget {
  const PremiumScreen({super.key});

  @override
  State<PremiumScreen> createState() => _PremiumScreenState();
}

class _PremiumScreenState extends State<PremiumScreen> {
  int _selected = 1; // 0 monthly, 1 yearly, 2 family

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Scaffold(
      backgroundColor: lk.canvas,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            ListView(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.screenH, 0, AppSpacing.screenH, 140),
              children: [
                _topBar(context),
                const SizedBox(height: 12),
                _hero(),
                const SizedBox(height: AppSpacing.xl),
                _section('Everything in Lakbay+'),
                _feature(
                    LucideIcons.sparkles,
                    'Unlimited Lakbay AI',
                    'Plan unlimited trips with the AI assistant. Free is capped at 3/day.'),
                _feature(LucideIcons.download, 'Offline city packs',
                    'Download Manila, Cebu, Davao, Boracay & more.'),
                _feature(LucideIcons.cloudRain, 'Priority flood alerts',
                    'Get NOAH + PAGASA alerts 5 min earlier than free.'),
                _feature(LucideIcons.eyeOff, 'Hidden Gem feed',
                    'Local-guide curated places not on the public map.'),
                _feature(LucideIcons.heart, 'Personal comfort coach',
                    'AI learns your prefs and routes around your sensitivities.'),
                _feature(LucideIcons.shield, 'Ad-free + private',
                    'No ads, no third-party data sharing.'),
                const SizedBox(height: AppSpacing.lg),
                _section('Choose your plan'),
                _planCard(
                  idx: 0,
                  title: 'Monthly',
                  price: '₱99',
                  period: '/month',
                  caption: 'Cancel anytime.',
                ),
                _planCard(
                  idx: 1,
                  title: 'Yearly',
                  price: '₱799',
                  period: '/year',
                  caption: 'Save 33% · best value',
                  badge: 'POPULAR',
                ),
                _planCard(
                  idx: 2,
                  title: 'Family · 4 seats',
                  price: '₱249',
                  period: '/month',
                  caption: 'Share with up to 4 family members.',
                ),
                const SizedBox(height: AppSpacing.lg),
                _testimonialCarousel(),
                const SizedBox(height: AppSpacing.lg),
                Center(
                  child: Text(
                    'Restore purchase  ·  Terms  ·  Privacy',
                    style: TextStyle(
                      color: context.lk.textSecondary,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: _ctaBar(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return Row(
      children: [
        IconButton(
          icon: const Icon(LucideIcons.x),
          onPressed: () => context.pop(),
        ),
        const Spacer(),
        TextButton(
          onPressed: () {},
          child: const Text('Restore'),
        ),
      ],
    );
  }

  Widget _hero() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
        boxShadow: [
          BoxShadow(
            color: AppColors.emerald600.withValues(alpha: 0.4),
            blurRadius: 30,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(LucideIcons.crown, color: Colors.white, size: 22),
              const SizedBox(width: 8),
              const Text('Lakbay+',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800)),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'The premium way to travel\nthe Philippines.',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.w800,
              height: 1.1,
              letterSpacing: -0.6,
            ),
          ).animate().fadeIn().slideY(begin: 0.15, end: 0),
          const SizedBox(height: 8),
          Text(
            'Unlimited AI trips · offline maps · priority alerts.',
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String text) => Padding(
        padding: const EdgeInsets.only(left: 4, bottom: 12, top: 4),
        child: Text(text,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w800)),
      );

  Widget _feature(IconData icon, String title, String body) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              gradient: AppColors.brandGradient,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(body,
                    style: TextStyle(
                        fontSize: 13,
                        color: context.lk.textSecondary,
                        height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _planCard({
    required int idx,
    required String title,
    required String price,
    required String period,
    required String caption,
    String? badge,
  }) {
    final selected = _selected == idx;
    final lk = context.lk;
    return GestureDetector(
      onTap: () => setState(() => _selected = idx),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        curve: Curves.easeOutCubic,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(
            color: selected ? AppColors.emerald600 : lk.border,
            width: selected ? 2 : 1,
          ),
          boxShadow: selected
              ? [
                  BoxShadow(
                    color: AppColors.emerald600.withValues(alpha: 0.18),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ]
              : [],
        ),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 180),
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? AppColors.emerald600 : Colors.transparent,
                border: Border.all(
                  color: selected ? AppColors.emerald600 : lk.border,
                  width: 2,
                ),
              ),
              child: selected
                  ? const Icon(LucideIcons.check,
                      color: Colors.white, size: 14)
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(title,
                          style: const TextStyle(
                              fontSize: 15, fontWeight: FontWeight.w800)),
                      if (badge != null) ...[
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.warning,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(badge,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                              )),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(caption,
                      style: TextStyle(
                          fontSize: 11, color: lk.textSecondary)),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(price,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.w800)),
                Text(period,
                    style: TextStyle(
                        fontSize: 11, color: lk.textSecondary)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _testimonialCarousel() {
    final items = [
      ('🚻', '"Found a clean CR in 30 seconds in MOA."', 'Maria · QC'),
      ('🌧️', '"Lakbay rerouted me around the España flood."', 'Joey · Pasig'),
      ('🤖', '"The AI plans Sundays better than I do."', 'Aileen · Cebu'),
    ];
    return SizedBox(
      height: 130,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final e = items[i];
          return Container(
            width: 260,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              border: Border.all(color: context.lk.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(e.$1, style: const TextStyle(fontSize: 26)),
                const SizedBox(height: 6),
                Expanded(
                  child: Text(
                    e.$2,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        height: 1.35),
                  ),
                ),
                Text(e.$3,
                    style: TextStyle(
                        fontSize: 11, color: context.lk.textSecondary)),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _ctaBar(BuildContext context) {
    final label = _selected == 0
        ? 'Start ₱99/month'
        : _selected == 1
            ? 'Start ₱799/year — save 33%'
            : 'Start Family ₱249/month';
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          padding: const EdgeInsets.fromLTRB(
              AppSpacing.screenH, 12, AppSpacing.screenH, 28),
          decoration: BoxDecoration(
            color: Theme.of(context)
                .colorScheme
                .surface
                .withValues(alpha: 0.85),
            border: Border(
              top: BorderSide(color: context.lk.border),
            ),
          ),
          child: Material(
            color: AppColors.emerald600,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            child: InkWell(
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              onTap: () {},
              child: Container(
                height: 54,
                alignment: Alignment.center,
                child: Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
