import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/state/notifications_store.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_spacing.dart';
import '../../core/theme/app_theme.dart';
import '../../data/models/notification_item.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  String _filter = 'All';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<NotificationsStore>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final store = context.watch<NotificationsStore>();
    final filtered = _applyFilter(store.all, _filter);
    final unreadCount = store.unreadCount;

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
            TextButton(
              onPressed: () => store.markAllRead(),
              child: const Text('Mark all read'),
            ),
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
      body: RefreshIndicator(
        onRefresh: () => store.load(force: true),
        child: _buildBody(context, store, filtered),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    NotificationsStore store,
    List<NotificationItem> filtered,
  ) {
    if (store.isLoading && store.all.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (store.error != null && store.all.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(AppSpacing.screenH),
        children: [
          const SizedBox(height: 100),
          Center(
            child: Column(
              children: [
                const Icon(LucideIcons.bellOff,
                    size: 56, color: AppColors.lightTextSecondary),
                const SizedBox(height: 12),
                const Text(
                  "Couldn't load notifications.",
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                Text(
                  '${store.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.lightTextSecondary,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => store.load(force: true),
                  icon: const Icon(LucideIcons.refreshCw, size: 16),
                  label: const Text('Retry'),
                ),
              ],
            ),
          ),
        ],
      );
    }
    return ListView(
      padding: const EdgeInsets.fromLTRB(
          AppSpacing.screenH, 8, AppSpacing.screenH, 32),
      children: [
        _filterChips(context),
        const SizedBox(height: AppSpacing.lg),
        if (filtered.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 60),
            child: Center(
              child: Text(
                'No notifications yet.',
                style: TextStyle(color: AppColors.lightTextSecondary),
              ),
            ),
          )
        else
          for (final n in filtered)
            _NotifTile(
              n: n,
              onTap: () => store.markRead(n.id),
            ),
      ],
    );
  }

  Widget _filterChips(BuildContext context) {
    final labels = ['All', 'Alerts', 'Trips', 'Community', 'Lakbay AI'];
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: labels.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final selected = _filter == labels[i];
          return GestureDetector(
            onTap: () => setState(() => _filter = labels[i]),
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: selected
                    ? AppColors.emerald600
                    : Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: context.lk.border),
              ),
              child: Text(
                labels[i],
                style: TextStyle(
                  color: selected ? Colors.white : context.lk.text,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  static List<NotificationItem> _applyFilter(
    List<NotificationItem> all,
    String filter,
  ) {
    switch (filter) {
      case 'Alerts':
        return all.where((n) => n.kind == NotifKind.flood).toList();
      case 'Trips':
        return all.where((n) => n.kind == NotifKind.trip).toList();
      case 'Community':
        return all
            .where((n) =>
                n.kind == NotifKind.community ||
                n.kind == NotifKind.comfort)
            .toList();
      case 'Lakbay AI':
        return all.where((n) => n.kind == NotifKind.ai).toList();
      case 'All':
      default:
        return all;
    }
  }
}

class _NotifTile extends StatelessWidget {
  final NotificationItem n;
  final VoidCallback onTap;
  const _NotifTile({required this.n, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final lk = context.lk;
    final (icon, tint) = _visual(n.kind);
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: Container(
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
                        _formatTime(n.createdAt),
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
      ),
    );
  }

  static String _formatTime(DateTime t) {
    final now = DateTime.now();
    final diff = now.difference(t);
    if (diff.inMinutes < 1) return 'now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat.yMMMd().format(t);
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
