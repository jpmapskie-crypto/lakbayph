import 'package:google_maps_flutter/google_maps_flutter.dart';

enum TripStatus { upcoming, ongoing, past }

enum TravelMode { drive, commute, walk, bike }

TripStatus _tripStatusFromJson(dynamic raw) {
  if (raw is int) return TripStatus.values[raw];
  if (raw is String) {
    final s = raw.toLowerCase();
    for (final v in TripStatus.values) {
      if (v.name.toLowerCase() == s) return v;
    }
  }
  return TripStatus.upcoming;
}

TravelMode _travelModeFromJson(dynamic raw) {
  if (raw is int) return TravelMode.values[raw];
  if (raw is String) {
    final s = raw.toLowerCase();
    for (final v in TravelMode.values) {
      if (v.name.toLowerCase() == s) return v;
    }
  }
  return TravelMode.drive;
}

class TripStop {
  final String placeId;
  final String name;
  final String etaLabel;
  final double comfortScore;
  final String emoji;

  const TripStop({
    required this.placeId,
    required this.name,
    required this.etaLabel,
    required this.comfortScore,
    required this.emoji,
  });

  factory TripStop.fromJson(Map<String, dynamic> json) => TripStop(
        placeId: (json['placeId'] as String?) ?? '',
        name: (json['name'] as String?) ?? '',
        etaLabel: (json['etaLabel'] as String?) ?? '',
        comfortScore: (json['comfortScore'] as num?)?.toDouble() ?? 0,
        emoji: (json['emoji'] as String?) ?? '📍',
      );
}

class Trip {
  final String id;
  final String title;
  final String coverEmoji;
  final LatLng origin;
  final LatLng destination;
  final String originLabel;
  final String destinationLabel;
  final DateTime startAt;
  final DateTime? endAt;
  final TripStatus status;
  final TravelMode mode;
  final double estimatedCostPhp;
  final List<TripStop> stops;
  final double progress; // 0..1 for ongoing

  const Trip({
    required this.id,
    required this.title,
    required this.coverEmoji,
    required this.origin,
    required this.destination,
    required this.originLabel,
    required this.destinationLabel,
    required this.startAt,
    required this.status,
    required this.mode,
    required this.estimatedCostPhp,
    required this.stops,
    this.endAt,
    this.progress = 0,
  });

  factory Trip.fromJson(Map<String, dynamic> json) => Trip(
        id: json['id'] as String,
        title: json['title'] as String,
        coverEmoji: (json['coverEmoji'] as String?) ?? '🧭',
        origin: LatLng(
          (json['originLat'] as num).toDouble(),
          (json['originLng'] as num).toDouble(),
        ),
        destination: LatLng(
          (json['destLat'] as num).toDouble(),
          (json['destLng'] as num).toDouble(),
        ),
        originLabel: (json['originLabel'] as String?) ?? '',
        destinationLabel: (json['destinationLabel'] as String?) ?? '',
        startAt: DateTime.parse(json['startAt'] as String),
        endAt: json['endAt'] != null
            ? DateTime.tryParse(json['endAt'].toString())
            : null,
        status: _tripStatusFromJson(json['status']),
        mode: _travelModeFromJson(json['mode']),
        estimatedCostPhp:
            (json['estimatedCostPhp'] as num?)?.toDouble() ?? 0,
        stops: (json['stops'] as List?)
                ?.map((e) => TripStop.fromJson(e as Map<String, dynamic>))
                .toList() ??
            const [],
        progress: (json['progress'] as num?)?.toDouble() ?? 0,
      );
}
