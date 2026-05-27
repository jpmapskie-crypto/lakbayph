class AppUser {
  final String id;
  final String email;
  final String name;
  final String avatarEmoji;

  const AppUser({
    required this.id,
    required this.email,
    required this.name,
    required this.avatarEmoji,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) => AppUser(
        id: json['id'] as String,
        email: json['email'] as String,
        name: (json['name'] as String?) ?? '',
        avatarEmoji: (json['avatarEmoji'] as String?) ?? '🧑',
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'email': email,
        'name': name,
        'avatarEmoji': avatarEmoji,
      };
}
