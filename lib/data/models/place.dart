import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:lucide_icons/lucide_icons.dart';

enum PlaceCategory {
  cr,
  food,
  coffee,
  dateSpot,
  gas,
  parking,
  convenience,
  charging,
  atm,
  tourist,
  hiddenGem,
}

extension PlaceCategoryX on PlaceCategory {
  String get label {
    switch (this) {
      case PlaceCategory.cr:
        return 'Restroom';
      case PlaceCategory.food:
        return 'Food';
      case PlaceCategory.coffee:
        return 'Coffee';
      case PlaceCategory.dateSpot:
        return 'Date Spots';
      case PlaceCategory.gas:
        return 'Gas';
      case PlaceCategory.parking:
        return 'Parking';
      case PlaceCategory.convenience:
        return 'Store';
      case PlaceCategory.charging:
        return 'Charging';
      case PlaceCategory.atm:
        return 'ATM';
      case PlaceCategory.tourist:
        return 'Tourist';
      case PlaceCategory.hiddenGem:
        return 'Hidden Gem';
    }
  }

  IconData get icon {
    switch (this) {
      case PlaceCategory.cr:
        return Icons.wc_rounded;
      case PlaceCategory.food:
        return LucideIcons.utensils;
      case PlaceCategory.coffee:
        return LucideIcons.coffee;
      case PlaceCategory.dateSpot:
        return LucideIcons.heart;
      case PlaceCategory.gas:
        return LucideIcons.fuel;
      case PlaceCategory.parking:
        return LucideIcons.parkingCircle;
      case PlaceCategory.convenience:
        return LucideIcons.shoppingBag;
      case PlaceCategory.charging:
        return LucideIcons.batteryCharging;
      case PlaceCategory.atm:
        return LucideIcons.banknote;
      case PlaceCategory.tourist:
        return LucideIcons.landmark;
      case PlaceCategory.hiddenGem:
        return LucideIcons.gem;
    }
  }
}

class ComfortBreakdown {
  final double cleanliness;
  final double safety;
  final double accessibility;
  final double value;

  const ComfortBreakdown({
    required this.cleanliness,
    required this.safety,
    required this.accessibility,
    required this.value,
  });

  factory ComfortBreakdown.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return const ComfortBreakdown(
          cleanliness: 0, safety: 0, accessibility: 0, value: 0);
    }
    return ComfortBreakdown(
      cleanliness: (json['cleanliness'] as num?)?.toDouble() ?? 0,
      safety: (json['safety'] as num?)?.toDouble() ?? 0,
      accessibility: (json['accessibility'] as num?)?.toDouble() ?? 0,
      value: (json['value'] as num?)?.toDouble() ?? 0,
    );
  }
}

PlaceCategory _placeCategoryFromJson(dynamic raw) {
  if (raw is int) return PlaceCategory.values[raw];
  if (raw is String) {
    final s = raw.toLowerCase();
    for (final c in PlaceCategory.values) {
      if (c.name.toLowerCase() == s) return c;
    }
  }
  return PlaceCategory.tourist;
}

class Place {
  final String id;
  final String name;
  final PlaceCategory category;
  final LatLng location;
  final String address;
  final double comfortScore; // 0..10
  final ComfortBreakdown breakdown;
  final List<String> tags;
  final String coverEmoji; // fallback emoji for MVP
  final String openHours;
  final String? phone;
  final int reviewCount;
  final int distanceMeters;
  final DateTime? lastVerifiedAt;
  final bool isOpen;
  final bool isFloodSafe;
  final String? coverImageUrl; // main image URL from backend/storage
  final List<String> imageUrls; // additional image URLs

  const Place({
    required this.id,
    required this.name,
    required this.category,
    required this.location,
    required this.address,
    required this.comfortScore,
    required this.breakdown,
    required this.tags,
    required this.coverEmoji,
    required this.openHours,
    required this.distanceMeters,
    this.phone,
    this.reviewCount = 0,
    this.lastVerifiedAt,
    this.isOpen = true,
    this.isFloodSafe = true,
    this.coverImageUrl,
    this.imageUrls = const [],
  });

  factory Place.fromJson(Map<String, dynamic> json) {
    return Place(
      id: json['id'] as String,
      name: json['name'] as String,
      category: _placeCategoryFromJson(json['category']),
      location: LatLng(
        (json['lat'] as num).toDouble(),
        (json['lng'] as num).toDouble(),
      ),
      address: (json['address'] as String?) ?? '',
      comfortScore: (json['comfortScore'] as num?)?.toDouble() ?? 0,
      breakdown: ComfortBreakdown.fromJson(
          json['breakdown'] as Map<String, dynamic>?),
      tags: (json['tags'] as List?)?.map((e) => e.toString()).toList() ?? const [],
      coverEmoji: (json['coverEmoji'] as String?) ?? '📍',
      openHours: (json['openHours'] as String?) ?? '',
      phone: json['phone'] as String?,
      reviewCount: (json['reviewCount'] as num?)?.toInt() ?? 0,
      distanceMeters: (json['distanceMeters'] as num?)?.toInt() ?? 0,
      lastVerifiedAt: json['lastVerifiedAt'] != null
          ? DateTime.tryParse(json['lastVerifiedAt'].toString())
          : null,
      isOpen: (json['isOpen'] as bool?) ?? true,
      isFloodSafe: (json['isFloodSafe'] as bool?) ?? true,
      coverImageUrl: json['coverImageUrl'] as String?,
      imageUrls:
          (json['imageUrls'] as List?)?.map((e) => e.toString()).toList() ??
              const [],
    );
  }
}
