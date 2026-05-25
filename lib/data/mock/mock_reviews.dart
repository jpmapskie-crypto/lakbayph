import '../models/review.dart';

class MockReviews {
  MockReviews._();

  static final List<Review> all = [
    Review(
      id: 'r1',
      placeId: 'p1',
      placeName: 'SM North EDSA — 3F Restroom',
      userName: 'Maria S.',
      userAvatarEmoji: '👩🏻',
      rating: 4.8,
      comfortScore: 9.4,
      body:
          'Sobrang linis ngayong umaga! May tissue at bidet. Verified ko nasa 3rd floor near foodcourt.',
      createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      likes: 42,
      comments: 8,
    ),
    Review(
      id: 'r2',
      placeId: 'p9',
      placeName: 'Sip & Gogh Maginhawa',
      userName: 'Carlo R.',
      userAvatarEmoji: '👨🏽',
      rating: 4.9,
      comfortScore: 9.5,
      body:
          'Hidden gem talaga. Mabilis ang Wi-Fi, may outlets sa bawat table, at pet-friendly. Latte art on point.',
      createdAt: DateTime.now().subtract(const Duration(hours: 7)),
      likes: 128,
      comments: 22,
    ),
    Review(
      id: 'r3',
      placeId: 'p2',
      placeName: 'Mang Larry\'s Isawan',
      userName: 'Anna L.',
      userAvatarEmoji: '👩🏽',
      rating: 4.6,
      comfortScore: 8.7,
      body:
          'Sulit pa rin after all these years! ₱20 isaw, may sukang special. Pumila kami ng 10 mins lang.',
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
      likes: 76,
      comments: 11,
    ),
    Review(
      id: 'r4',
      placeId: 'p4',
      placeName: 'Ayala Triangle Parking',
      userName: 'Liam D.',
      userAvatarEmoji: '🧑🏻',
      rating: 4.7,
      comfortScore: 9.1,
      body:
          'Safe and well-lit at night. CCTV everywhere. Pricey pero worth it kung may importanteng meeting.',
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
      likes: 34,
      comments: 4,
    ),
  ];
}
