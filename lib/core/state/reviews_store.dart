import 'package:flutter/foundation.dart';

import '../services/api_service.dart';
import '../../data/models/review.dart';

class ReviewsStore extends ChangeNotifier {
  List<Review> _reviews = const [];
  bool _loading = false;
  Object? _error;

  List<Review> get all => _reviews;
  bool get isLoading => _loading;
  Object? get error => _error;

  List<Review> forPlace(String placeId) =>
      _reviews.where((r) => r.placeId == placeId).toList();

  Future<void> load({bool force = false}) async {
    if (_loading) return;
    if (_reviews.isNotEmpty && !force) return;
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _reviews = await ApiService.instance.getReviews();
    } catch (e, st) {
      _error = e;
      debugPrint('ReviewsStore.load failed: $e\n$st');
    } finally {
      _loading = false;
      notifyListeners();
    }
  }
}
