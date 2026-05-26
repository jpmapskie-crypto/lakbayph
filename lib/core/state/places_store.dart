import 'package:flutter/foundation.dart';

import '../services/api_service.dart';
import '../../data/models/place.dart';

/// In-memory cache + loader for Place data from the backend.
class PlacesStore extends ChangeNotifier {
  List<Place> _places = const [];
  bool _loading = false;
  Object? _error;

  List<Place> get all => _places;
  bool get isLoading => _loading;
  Object? get error => _error;
  bool get isReady => _places.isNotEmpty;

  List<Place> byCategory(PlaceCategory c) =>
      _places.where((p) => p.category == c).toList();

  Place? findById(String id) {
    for (final p in _places) {
      if (p.id == id) return p;
    }
    return null;
  }

  Future<void> load({bool force = false}) async {
    if (_loading) return;
    if (_places.isNotEmpty && !force) return;
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _places = await ApiService.instance.getNearbyPlaces();
    } catch (e, st) {
      _error = e;
      debugPrint('PlacesStore.load failed: $e\n$st');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
