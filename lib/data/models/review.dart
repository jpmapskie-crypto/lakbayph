class Review {
  final String id;
  final String placeId;
  final String placeName;
  final String userName;
  final String userAvatarEmoji;
  final double rating; // 0..5
  final double comfortScore; // 0..10
  final String body;
  final DateTime createdAt;
  final int likes;
  final int comments;

  const Review({
    required this.id,
    required this.placeId,
    required this.placeName,
    required this.userName,
    required this.userAvatarEmoji,
    required this.rating,
    required this.comfortScore,
    required this.body,
    required this.createdAt,
    this.likes = 0,
    this.comments = 0,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
        id: json['id'] as String,
        placeId: (json['placeId'] as String?) ?? '',
        placeName: (json['placeName'] as String?) ?? '',
        userName: (json['userName'] as String?) ?? 'Anonymous',
        userAvatarEmoji: (json['userAvatarEmoji'] as String?) ?? '👤',
        rating: (json['rating'] as num?)?.toDouble() ?? 0,
        comfortScore: (json['comfortScore'] as num?)?.toDouble() ?? 0,
        body: (json['body'] as String?) ?? '',
        createdAt: json['createdAt'] != null
            ? DateTime.tryParse(json['createdAt'].toString()) ?? DateTime.now()
            : DateTime.now(),
        likes: (json['likes'] as num?)?.toInt() ?? 0,
        comments: (json['comments'] as num?)?.toInt() ?? 0,
      );
}
