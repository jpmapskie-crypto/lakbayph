class AppUser {
  final String id;
  final String username;
  final String avatarEmoji;
  final int tripPlanCredits;

  const AppUser({
    required this.id,
    required this.username,
    required this.avatarEmoji,
    required this.tripPlanCredits,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) => AppUser(
        id: json['id'] as String,
        username: (json['username'] as String?) ?? '',
        avatarEmoji: (json['avatarEmoji'] as String?) ?? '🧭',
        tripPlanCredits: (json['tripPlanCredits'] as num?)?.toInt() ?? 0,
      );

  AppUser copyWith({String? username, String? avatarEmoji, int? tripPlanCredits}) =>
      AppUser(
        id: id,
        username: username ?? this.username,
        avatarEmoji: avatarEmoji ?? this.avatarEmoji,
        tripPlanCredits: tripPlanCredits ?? this.tripPlanCredits,
      );
}
