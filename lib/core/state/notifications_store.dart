import 'package:flutter/foundation.dart';

import '../services/api_service.dart';
import '../../data/models/notification_item.dart';

class NotificationsStore extends ChangeNotifier {
  List<NotificationItem> _items = const [];
  bool _loading = false;
  Object? _error;
  String? _userId;

  List<NotificationItem> get all => _items;
  bool get isLoading => _loading;
  Object? get error => _error;
  int get unreadCount => _items.where((n) => n.unread).length;

  void setUser(String? userId) {
    if (_userId == userId) return;
    _userId = userId;
    _items = const [];
  }

  Future<void> load({bool force = false}) async {
    if (_loading) return;
    if (_items.isNotEmpty && !force) return;
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _items = await ApiService.instance.getNotifications(userId: _userId);
    } catch (e, st) {
      _error = e;
      debugPrint('NotificationsStore.load failed: $e\n$st');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> markRead(String id) async {
    try {
      await ApiService.instance.markNotificationRead(id);
      _items = [
        for (final n in _items)
          if (n.id == id)
            NotificationItem(
              id: n.id,
              kind: n.kind,
              title: n.title,
              body: n.body,
              unread: false,
              createdAt: n.createdAt,
              userId: n.userId,
            )
          else
            n,
      ];
      notifyListeners();
    } catch (e, st) {
      debugPrint('NotificationsStore.markRead failed: $e\n$st');
    }
  }

  Future<void> markAllRead() async {
    try {
      await ApiService.instance.markAllNotificationsRead(userId: _userId);
      _items = [
        for (final n in _items)
          NotificationItem(
            id: n.id,
            kind: n.kind,
            title: n.title,
            body: n.body,
            unread: false,
            createdAt: n.createdAt,
            userId: n.userId,
          ),
      ];
      notifyListeners();
    } catch (e, st) {
      debugPrint('NotificationsStore.markAllRead failed: $e\n$st');
    }
  }
}
