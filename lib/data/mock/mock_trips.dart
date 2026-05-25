import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../models/trip.dart';

class MockTrips {
  MockTrips._();

  static final List<Trip> all = [
    Trip(
      id: 't1',
      title: 'Weekend in Tagaytay',
      coverEmoji: '🌋',
      origin: const LatLng(14.5995, 120.9842),
      destination: const LatLng(14.1153, 120.9621),
      originLabel: 'Manila',
      destinationLabel: 'Tagaytay',
      startAt: DateTime.now().add(const Duration(days: 3)),
      endAt: DateTime.now().add(const Duration(days: 5)),
      status: TripStatus.upcoming,
      mode: TravelMode.drive,
      estimatedCostPhp: 1800,
      stops: const [
        TripStop(
          placeId: 'p3',
          name: 'Shell Select — EDSA',
          etaLabel: '20 min',
          comfortScore: 8.9,
          emoji: '⛽',
        ),
        TripStop(
          placeId: 'p9',
          name: 'Bulalo stop at Mahogany Market',
          etaLabel: '1h 20m',
          comfortScore: 8.6,
          emoji: '🍲',
        ),
      ],
    ),
    Trip(
      id: 't2',
      title: 'Daily commute — Cubao to Makati',
      coverEmoji: '🚇',
      origin: const LatLng(14.6228, 121.0535),
      destination: const LatLng(14.5547, 121.0244),
      originLabel: 'Cubao',
      destinationLabel: 'Ayala',
      startAt: DateTime.now().subtract(const Duration(hours: 1)),
      status: TripStatus.ongoing,
      mode: TravelMode.commute,
      estimatedCostPhp: 35,
      progress: 0.42,
      stops: const [
        TripStop(
          placeId: 'p7',
          name: 'BPI ATM — Glorietta',
          etaLabel: '18 min',
          comfortScore: 8.4,
          emoji: '🏧',
        ),
      ],
    ),
    Trip(
      id: 't3',
      title: 'Banaue Rice Terraces',
      coverEmoji: '🌾',
      origin: const LatLng(14.5995, 120.9842),
      destination: const LatLng(16.9089, 121.0584),
      originLabel: 'Manila',
      destinationLabel: 'Banaue',
      startAt: DateTime.now().subtract(const Duration(days: 30)),
      endAt: DateTime.now().subtract(const Duration(days: 27)),
      status: TripStatus.past,
      mode: TravelMode.drive,
      estimatedCostPhp: 6200,
      stops: const [],
    ),
  ];
}
