import 'package:flutter/foundation.dart';

import '../services/api_service.dart';
import '../../data/models/app_user.dart';

class AuthStore extends ChangeNotifier {
  AppUser? _user;
  bool _loading = false;
  Object? _error;

  AppUser? get user => _user;
  bool get isLoading => _loading;
  Object? get error => _error;
  bool get isAuthenticated => _user != null;

  Future<bool> login(String email, String password) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _user = await ApiService.instance.login(email: email, password: password);
      return true;
    } catch (e, st) {
      _error = e;
      debugPrint('AuthStore.login failed: $e\n$st');
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  Future<bool> register(String email, String password, String name) async {
    _loading = true;
    _error = null;
    notifyListeners();
    try {
      _user = await ApiService.instance.register(
        email: email,
        password: password,
        name: name,
      );
      return true;
    } catch (e, st) {
      _error = e;
      debugPrint('AuthStore.register failed: $e\n$st');
      return false;
    } finally {
      _loading = false;
      notifyListeners();
    }
  }

  void logout() {
    _user = null;
    notifyListeners();
  }
}
