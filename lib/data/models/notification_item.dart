enum NotifKind { flood, trip, comfort, community, system, ai }

class NotificationItem {
  final String id;
  final NotifKind kind;
  final String title;
  final String body;
  final bool unread;
  final DateTime createdAt;
  final String? userId;

  const NotificationItem({
    required this.id,
    required this.kind,
    required this.title,
    required this.body,
    required this.unread,
    required this.createdAt,
    this.userId,
  });

  factory NotificationItem.fromJson(Map<String, dynamic> json) => NotificationItem(
        id: json['id'] as String,
        kind: _kindFromString(json['kind']?.toString()),
        title: (json['title'] as String?) ?? '',
        body: (json['body'] as String?) ?? '',
        unread: (json['unread'] as bool?) ?? false,
        createdAt: DateTime.tryParse(json['createdAt']?.toString() ?? '') ??
            DateTime.now(),
        userId: json['userId'] as String?,
      );

  static NotifKind _kindFromString(String? raw) {
    switch (raw?.toLowerCase()) {
      case 'flood':
        return NotifKind.flood;
      case 'trip':
        return NotifKind.trip;
      case 'comfort':
        return NotifKind.comfort;
      case 'community':
        return NotifKind.community;
      case 'ai':
        return NotifKind.ai;
      case 'system':
      default:
        return NotifKind.system;
    }
  }
}
