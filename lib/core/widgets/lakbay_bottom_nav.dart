import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../theme/app_spacing.dart';
import '../theme/app_theme.dart';
import 'ai_orb.dart';

class NavItemSpec {
  final IconData icon;
  final String label;
  const NavItemSpec(this.icon, this.label);
}

const lakbayNavItems = [
  NavItemSpec(LucideIcons.home, 'Home'),
  NavItemSpec(LucideIcons.map, 'Map'),
  NavItemSpec(LucideIcons.sparkles, 'AI'), // center elevated
  NavItemSpec(LucideIcons.bookmark, 'Trips'),
  NavItemSpec(LucideIcons.user, 'Profile'),
];

class LakbayBottomNav extends StatelessWidget {
  final int index;
  final ValueChanged<int> onChanged;

  const LakbayBottomNav({
    super.key,
    required this.index,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final surface = Theme.of(context).colorScheme.surface;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.lg,
          AppSpacing.md,
        ),
        child: Container(
          height: 72,
          decoration: BoxDecoration(
            color: surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            border: Border.all(color: lk.border),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Row(
            children: List.generate(lakbayNavItems.length, (i) {
              final item = lakbayNavItems[i];
              final isCenter = i == 2;
              final selected = index == i;
              return Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => onChanged(i),
                  child: isCenter
                      ? Center(
                          child: AnimatedScale(
                            scale: selected ? 1.06 : 1.0,
                            duration: const Duration(milliseconds: 200),
                            child: const AiOrb(size: 52),
                          ),
                        )
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                color: selected
                                    ? lk.border.withValues(alpha: 0.6)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                item.icon,
                                size: 22,
                                color: selected
                                    ? Theme.of(context).colorScheme.primary
                                    : lk.textSecondary,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              item.label,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: selected
                                    ? FontWeight.w600
                                    : FontWeight.w500,
                                color: selected
                                    ? Theme.of(context).colorScheme.primary
                                    : lk.textSecondary,
                              ),
                            ),
                          ],
                        ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
