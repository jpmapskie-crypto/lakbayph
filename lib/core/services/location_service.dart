import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

/// Wraps geolocator with permission handling.
class LocationService {
  LocationService._();
  static final LocationService instance = LocationService._();

  LatLng? _cached;
  DateTime? _cachedAt;

  /// Returns the current device location, requesting permission if needed.
  /// Returns `null` if the user denies permission or the service is disabled.
  ///
  /// Cached for 60 seconds to avoid repeated permission prompts.
  Future<LatLng?> getCurrent({bool forceRefresh = false}) async {
    if (!forceRefresh &&
        _cached != null &&
        _cachedAt != null &&
        DateTime.now().difference(_cachedAt!) < const Duration(seconds: 60)) {
      return _cached;
    }

    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) return null;

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) return null;
      }
      if (permission == LocationPermission.deniedForever) return null;

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 12),
        ),
      );

      final result = LatLng(position.latitude, position.longitude);
      _cached = result;
      _cachedAt = DateTime.now();
      return result;
    } catch (_) {
      return null;
    }
  }

  /// Returns a human-readable status describing why location is unavailable,
  /// or null if it's working.
  Future<String?> getDenialReason() async {
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) return 'Location services are off on your device.';
    final perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      return 'Location permission was denied.';
    }
    if (perm == LocationPermission.deniedForever) {
      return 'Location permission is permanently denied. Open settings to allow.';
    }
    return null;
  }
}
