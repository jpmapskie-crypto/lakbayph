import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_service.dart';
import '../../data/models/app_user.dart';

/// Result of attempting to spend a trip-planning credit.
enum CreditOutcome { spent, exhausted, error }

class AuthStore extends ChangeNotifier {
  static const _prefsKey = 'auth.user.id';

  AppUser? _user;
  bool _loading = false;
  Object? _error;

  AppUser? get user => _user;
  bool get isLoading => _loading;
  Object? get error => _error;
  bool get isAuthenticated => _user != null;
  int get creditsRemaining => _user?.tripPlanCredits ?? 0;
  bool get hasCredits => creditsRemaining > 0;

  /// Restores a previously signed-in user from local storage. Best-effort —
  /// any error simply leaves the store unauthenticated.
  Future<void> restore() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final id = prefs.getString(_prefsKey);
      if (id == null || id.isEmpty) return;
      _user = await ApiService.instance.getMe(id);
      notifyListeners();
    } catch (e, st) {
      debugPrint('AuthStore.restore failed: $e\n$st');
    }
  }

  Future<bool> signIn(String username) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _user = await ApiService.instance.signIn(username);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefsKey, _user!.id);
      return true;
    } catch (e, st) {
      _error = e;
      debugPrint('AuthStore.signIn failed: $e\n$st');
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    _user = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
    notifyListeners();
  }

  /// Spends one trip-planning credit on the server. Updates the cached user
  /// on success and returns whether the action was permitted.
  Future<CreditOutcome> consumeTripPlanCredit() async {
    final id = _user?.id;
    if (id == null) return CreditOutcome.error;
    if (!hasCredits) return CreditOutcome.exhausted;
    try {
      _user = await ApiService.instance.consumeTripPlanCredit(id);
      notifyListeners();
      return CreditOutcome.spent;
    } on ApiException catch (e) {
      if (e.statusCode == 402) {
        _user = _user?.copyWith(tripPlanCredits: 0);
        notifyListeners();
        return CreditOutcome.exhausted;
      }
      debugPrint('AuthStore.consumeTripPlanCredit failed: $e');
      return CreditOutcome.error;
    } catch (e, st) {
      debugPrint('AuthStore.consumeTripPlanCredit failed: $e\n$st');
      return CreditOutcome.error;
    }
  }
}
