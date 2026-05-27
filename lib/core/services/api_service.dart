import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import '../../data/models/app_user.dart';
import '../../data/models/notification_item.dart';
import '../../data/models/place.dart';
import '../../data/models/review.dart';
import '../../data/models/trip.dart';

/// Thin HTTP client for the LakbayPH backend.
class ApiService {
  ApiService._();
  static final ApiService instance = ApiService._();

  final http.Client _client = http.Client();
  static const Duration _timeout = Duration(seconds: 15);

  Uri _u(String path, [Map<String, dynamic>? query]) {
    final base = Uri.parse(ApiConfig.baseUrl);
    return Uri(
      scheme: base.scheme,
      host: base.host,
      port: base.hasPort ? base.port : null,
      path: path,
      queryParameters: query?.map((k, v) => MapEntry(k, v.toString())),
    );
  }

  // ---- Places ----------------------------------------------------------

  Future<List<Place>> getNearbyPlaces({
    double lat = 14.6091,
    double lng = 121.0223,
    PlaceCategory? category,
    int radius = 5000,
  }) async {
    final res = await _client
        .get(_u('/api/places/nearby', {
          'lat': lat,
          'lng': lng,
          'radius': radius,
          if (category != null) 'category': category.name,
        }))
        .timeout(_timeout);
    _ensureOk(res);
    final list = jsonDecode(res.body) as List;
    return list.map((e) => Place.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Place> getPlaceById(String id) async {
    final res = await _client.get(_u('/api/places/$id')).timeout(_timeout);
    _ensureOk(res);
    return Place.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  // ---- Trips -----------------------------------------------------------

  Future<List<Trip>> getTrips() async {
    final res = await _client.get(_u('/api/trips')).timeout(_timeout);
    _ensureOk(res);
    final list = jsonDecode(res.body) as List;
    return list.map((e) => Trip.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Trip> createTrip(Map<String, dynamic> trip) async {
    final res = await _client
        .post(
          _u('/api/trips'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(trip),
        )
        .timeout(_timeout);
    _ensureOk(res);
    return Trip.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  // ---- Reviews ---------------------------------------------------------

  Future<List<Review>> getReviews() async {
    final res = await _client.get(_u('/api/reviews')).timeout(_timeout);
    _ensureOk(res);
    final list = jsonDecode(res.body) as List;
    return list.map((e) => Review.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<List<Review>> getReviewsForPlace(String placeId) async {
    final res =
        await _client.get(_u('/api/reviews/place/$placeId')).timeout(_timeout);
    _ensureOk(res);
    final list = jsonDecode(res.body) as List;
    return list.map((e) => Review.fromJson(e as Map<String, dynamic>)).toList();
  }

  Future<Review> createReview(Map<String, dynamic> review) async {
    final res = await _client
        .post(
          _u('/api/reviews'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode(review),
        )
        .timeout(_timeout);
    _ensureOk(res);
    return Review.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  // ---- Auth ------------------------------------------------------------

  /// Signs in by username only (no password). Creates the account on first
  /// use, granting the default trip-plan credit allowance.
  Future<AppUser> signIn(String username) async {
    final res = await _client
        .post(
          _u('/api/auth/sign-in'),
          headers: {'Content-Type': 'application/json'},
          body: jsonEncode({'username': username}),
        )
        .timeout(_timeout);
    _ensureOk(res);
    return AppUser.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  Future<AppUser> getMe(String id) async {
    final res = await _client.get(_u('/api/auth/me/$id')).timeout(_timeout);
    _ensureOk(res);
    return AppUser.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  /// Decrements the user's trip-plan credit on the server. Returns the
  /// updated user. Throws ApiException with statusCode 402 when no credits
  /// remain.
  Future<AppUser> consumeTripPlanCredit(String userId) async {
    final res = await _client
        .post(_u('/api/auth/$userId/consume-credit'))
        .timeout(_timeout);
    _ensureOk(res);
    return AppUser.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
  }

  // ---- Notifications ---------------------------------------------------

  Future<List<NotificationItem>> getNotifications({String? userId}) async {
    final res = await _client
        .get(_u('/api/notifications', {if (userId != null) 'userId': userId}))
        .timeout(_timeout);
    _ensureOk(res);
    final list = jsonDecode(res.body) as List;
    return list
        .map((e) => NotificationItem.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> markNotificationRead(String id) async {
    final res =
        await _client.post(_u('/api/notifications/$id/read')).timeout(_timeout);
    _ensureOk(res);
  }

  Future<int> markAllNotificationsRead({String? userId}) async {
    final res = await _client
        .post(_u(
            '/api/notifications/read-all', {if (userId != null) 'userId': userId}))
        .timeout(_timeout);
    _ensureOk(res);
    final body = jsonDecode(res.body) as Map<String, dynamic>;
    return (body['count'] as num?)?.toInt() ?? 0;
  }

  // ---- helpers ---------------------------------------------------------

  void _ensureOk(http.Response res) {
    if (res.statusCode < 200 || res.statusCode >= 300) {
      debugPrint(
          'ApiService HTTP ${res.statusCode} ${res.request?.method} '
          '${res.request?.url}: ${res.body}');
      throw ApiException(res.statusCode, res.body);
    }
  }
}

class ApiException implements Exception {
  final int statusCode;
  final String body;
  ApiException(this.statusCode, this.body);
  @override
  String toString() => 'ApiException($statusCode): $body';
}
