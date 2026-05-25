import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';

enum NotifKind { flood, trip, comfort, community, system, ai }

class _Notif {
  final NotifKind kind;
  final String title;
  final String body;
  final String time;
  final bool unread;
  const _Notif(this.kind, this.title, this.body, this.time,
      {this.unread = false});
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const _items = <_Notif>[
    _Notif(
      NotifKind.flood,
      'Flood alert · España Blvd',
      'Knee-deep flooding reported · reroute suggested.',
      '2m ago',
      unread: true,
    ),
    _Notif(
      NotifKind.trip,
      'Continue your trip to BGC',
      "You're 12 min away from High Street. Tap to resume.",
      '12m ago',
      unread: true,
    ),
    _Notif(
      NotifKind.comfort,
      'CR Verified · SM North 3F',
      'Maria S. just confirmed clean conditions (9.4 Comfort).',
      '34m ago',
    ),
    _Notif(
      NotifKind.ai,
      'Lakbay suggests a Sunday plan',
      'Antipolo + Sip & Gogh + Pinto Art Museum. 4h, ₱680.',
      '2h ago',
    ),
    _Notif(
      NotifKind.community,
      'You earned the “Cleanliness Sentinel” badge',
      '+50 Comfort Points · Lv. 5 unlocked',
      '4h ago',
    ),
    _Notif(
      NotifKind.system,
      'Offline Manila pack updated',
      '180 MB · refreshed with latest CR data.',
      'Yesterday',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final unreadCount = _items.where((e) => e.unread).length;
    return Scaffold(
      backgroundColor: lk.canvas,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(LucideIcons.arrowLeft),
          onPressed: () => context.pop(),
        ),
        title: const Text('Notifications'),
        actions: [
          if (unreadCount > 0)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.emerald100,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '$unreadCount new',
                    style: const TextStyle(
                      color: AppColors.emerald600,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
            AppSpacing.screenH, 8, AppSpacing.screenH, 32),
        children: [
          _filterChips(context),
          const SizedBox(height: AppSpacing.lg),
          for (final n in _items) _NotifTile(n: n),
        ],
      ),
    );
  }

  Widget _filterChips(BuildContext context) {
    final labels = ['All', 'Alerts', 'Trips', 'Community', 'Lakbay AI'];
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: labels.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) => Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: i == 0
                ? AppColors.emerald600
                : Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: context.lk.border),
          ),
          child: Text(
            labels[i],
            style: TextStyle(
              color: i == 0 ? Colors.white : context.lk.text,
              fontWeight: FontWeight.w600,
              fontSize: 13,
            ),
          ),
        ),
      ),
    );
  }
}

class _NotifTile extends StatelessWidget {
  final _Notif n;
  const _NotifTile({required this.n});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final (icon, tint) = _visual(n.kind);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(
          color: n.unread ? AppColors.emerald600 : lk.border,
          width: n.unread ? 1.5 : 1,
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: tint.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: tint, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        n.title,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    Text(
                      n.time,
                      style: TextStyle(
                        color: lk.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  n.body,
                  style: TextStyle(
                    color: lk.textSecondary,
                    fontSize: 13,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  (IconData, Color) _visual(NotifKind k) {
    switch (k) {
      case NotifKind.flood:
        return (LucideIcons.cloudRain, AppColors.danger);
      case NotifKind.trip:
        return (LucideIcons.navigation, AppColors.sky500);
      case NotifKind.comfort:
        return (LucideIcons.shieldCheck, AppColors.emerald600);
      case NotifKind.community:
        return (LucideIcons.award, AppColors.warning);
      case NotifKind.system:
        return (LucideIcons.info, AppColors.lightTextSecondary);
      case NotifKind.ai:
        return (LucideIcons.sparkles, AppColors.sky500);
    }
  }
}
