import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'location_service.dart';

/// Result of a directions launch attempt.
class DirectionsResult {
  final bool launched;
  final bool usedCurrentLocation;
  final String? errorMessage;
  const DirectionsResult({
    required this.launched,
    required this.usedCurrentLocation,
    this.errorMessage,
  });
}

/// Helper for launching turn-by-turn directions in external map apps.
/// Always tries to use the user's real GPS location as origin first;
/// falls back to "My Location" (Google Maps' own geolocation) if denied.
class DirectionsService {
  DirectionsService._();

  /// Open directions in Google Maps from the user's current GPS location
  /// to [destination] (lat/lng) or [destinationName] (text search).
  ///
  /// If [useCurrentLocation] is true (default), prompts for location permission
  /// and embeds the exact lat/lng as origin. If the user denies, falls back to
  /// Google Maps' own geolocation by omitting the origin.
  static Future<DirectionsResult> openDirections({
    LatLng? destination,
    String? destinationName,
    bool useCurrentLocation = true,
  }) async {
    LatLng? origin;
    if (useCurrentLocation) {
      origin = await LocationService.instance.getCurrent();
    }

    final uri = _buildDirectionsUri(
      origin: origin,
      destination: destination,
      destinationName: destinationName,
    );
    if (uri == null) {
      return const DirectionsResult(
        launched: false,
        usedCurrentLocation: false,
        errorMessage: 'No destination provided.',
      );
    }

    try {
      final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
      return DirectionsResult(
        launched: ok,
        usedCurrentLocation: origin != null,
        errorMessage: ok ? null : 'Could not open Google Maps.',
      );
    } catch (e) {
      return DirectionsResult(
        launched: false,
        usedCurrentLocation: origin != null,
        errorMessage: e.toString(),
      );
    }
  }

  /// Open a place by name (search) in Google Maps.
  static Future<bool> openPlaceSearch(String query) async {
    final encoded = Uri.encodeComponent(query);
    final uri =
        Uri.parse('https://www.google.com/maps/search/?api=1&query=$encoded');
    return launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  static Uri? _buildDirectionsUri({
    LatLng? origin,
    LatLng? destination,
    String? destinationName,
  }) {
    String dest;
    if (destinationName != null && destinationName.trim().isNotEmpty) {
      dest = Uri.encodeComponent(destinationName.trim());
    } else if (destination != null) {
      dest = '${destination.latitude},${destination.longitude}';
    } else {
      return null;
    }

    final params = <String, String>{
      'api': '1',
      'destination': dest,
      'travelmode': 'driving',
    };
    if (origin != null) {
      params['origin'] = '${origin.latitude},${origin.longitude}';
    }

    final qs = params.entries
        .map((e) =>
            '${Uri.encodeQueryComponent(e.key)}=${e.value.contains('%') ? e.value : Uri.encodeQueryComponent(e.value)}')
        .join('&');
    return Uri.parse('https://www.google.com/maps/dir/?$qs');
  }
}
