import 'package:flutter/foundation.dart';

import '../services/api_service.dart';
import '../../data/models/trip.dart';

class TripsStore extends ChangeNotifier {
  List<Trip> _trips = const [];
  bool _loading = false;
  Object? _error;

  List<Trip> get all => _trips;
  bool get isLoading => _loading;
  Object? get error => _error;

  List<Trip> byStatus(TripStatus s) =>
      _trips.where((t) => t.status == s).toList();

  Future<void> load({bool force = false}) async {
    if (_loading) return;
    if (_trips.isNotEmpty && !force) return;
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _trips = await ApiService.instance.getTrips();
    } catch (e, st) {
      _error = e;
      debugPrint('TripsStore.load failed: $e\n$st');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  /// Optimistically add a locally-created trip (e.g., from the AI chat).
  void addLocal(Trip trip) {
    _trips = [trip, ..._trips];
    notifyListeners();
  }
}
