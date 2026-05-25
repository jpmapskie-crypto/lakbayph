import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

class FloodAlertScreen extends StatelessWidget {
  const FloodAlertScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    return Scaffold(
      backgroundColor: lk.canvas,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 220,
            backgroundColor: AppColors.danger,
            leading: IconButton(
              icon: const Icon(LucideIcons.arrowLeft, color: Colors.white),
              onPressed: () => context.pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              title: const Text(
                'Flood alerts · Metro Manila',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700),
              ),
              background: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      AppColors.danger,
                      AppColors.warning,
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -30,
                      bottom: -20,
                      child: Icon(
                        LucideIcons.cloudRain,
                        size: 220,
                        color: Colors.white.withValues(alpha: 0.18),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 70, 20, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Text(
                              'LIVE · PAGASA + NOAH + community',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(
                AppSpacing.screenH, AppSpacing.lg, AppSpacing.screenH, 32),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _summaryCard(context),
                const SizedBox(height: AppSpacing.lg),
                _section('Active flood zones'),
                _zoneTile(context,
                    name: 'España Blvd · Lacson Ave',
                    severity: 'Knee-deep',
                    when: '2 min ago',
                    severityColor: AppColors.danger,
                    confirmed: 14)
                    .animate()
                    .fadeIn(duration: 350.ms)
                    .slideY(begin: 0.1, end: 0),
                _zoneTile(context,
                    name: 'Araneta Ave near Welcome Rotonda',
                    severity: 'Gutter-deep',
                    when: '7 min ago',
                    severityColor: AppColors.warning,
                    confirmed: 6),
                _zoneTile(context,
                    name: 'C-5 Service Rd · Pasig',
                    severity: 'Light puddles',
                    when: '18 min ago',
                    severityColor: AppColors.info,
                    confirmed: 3),
                const SizedBox(height: AppSpacing.lg),
                _section('PAGASA forecast'),
                _forecastRow(context, time: '4 PM', rain: 'Heavy', mm: 22.4),
                _forecastRow(context, time: '5 PM', rain: 'Heavy', mm: 18.1),
                _forecastRow(context, time: '6 PM', rain: 'Moderate', mm: 8.6),
                _forecastRow(context, time: '7 PM', rain: 'Light', mm: 2.1),
                const SizedBox(height: AppSpacing.lg),
                _reportBtn(context),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.danger.withValues(alpha: 0.12),
            AppColors.warning.withValues(alpha: 0.06),
          ],
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.danger.withValues(alpha: 0.4)),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: AppColors.danger,
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Icon(LucideIcons.alertTriangle,
                color: Colors.white, size: 26),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '3 active flood zones near you',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: context.lk.text,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Lakbay AI is rerouting your saved trips automatically.',
                  style: TextStyle(
                    color: context.lk.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _section(String text) => Padding(
        padding: const EdgeInsets.only(left: 4, bottom: 8, top: 4),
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

  Widget _zoneTile(BuildContext context,
      {required String name,
      required String severity,
      required String when,
      required Color severityColor,
      required int confirmed}) {
    final lk = context.lk;
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: lk.border),
      ),
      child: Row(
        children: [
          Container(
            width: 10,
            height: 60,
            decoration: BoxDecoration(
              color: severityColor,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 14)),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: severityColor.withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        severity,
                        style: TextStyle(
                          color: severityColor,
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('$confirmed confirms · $when',
                        style: TextStyle(
                            color: lk.textSecondary, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          Icon(LucideIcons.chevronRight,
              size: 18, color: lk.textTertiary),
        ],
      ),
    );
  }

  Widget _forecastRow(BuildContext context,
      {required String time, required String rain, required double mm}) {
    final lk = context.lk;
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: lk.border),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 60,
            child: Text(time,
                style: const TextStyle(
                    fontWeight: FontWeight.w700, fontSize: 13)),
          ),
          Expanded(
            child: Stack(
              children: [
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: lk.border,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: (mm / 25).clamp(0.0, 1.0),
                  child: Container(
                    height: 8,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.info, AppColors.danger],
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 90,
            child: Text(
              '$rain · ${mm.toStringAsFixed(1)} mm',
              textAlign: TextAlign.right,
              style: TextStyle(
                  color: lk.textSecondary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _reportBtn(BuildContext context) {
    return Material(
      color: AppColors.emerald600,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        onTap: () {},
        child: Container(
          height: 54,
          alignment: Alignment.center,
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(LucideIcons.cameraOff, color: Colors.white, size: 18),
              SizedBox(width: 8),
              Text(
                'Report flooding in your area',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
