import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Global app state — theme mode, onboarding flag, offline mode, text size, language.
class AppState extends ChangeNotifier {
  static const _kThemeMode = 'theme_mode';
  static const _kOnboarded = 'onboarded';
  static const _kOffline = 'offline_mode';
  static const _kTextScale = 'text_scale';
  static const _kLanguage = 'language_code';

  ThemeMode _themeMode = ThemeMode.system;
  bool _onboarded = false;
  bool _offlineMode = false;
  double _textScale = 1.0;
  String _languageCode = 'en';

  ThemeMode get themeMode => _themeMode;
  bool get onboarded => _onboarded;
  bool get offlineMode => _offlineMode;
  double get textScale => _textScale;
  String get languageCode => _languageCode;
  Locale get locale => Locale(_languageCode);

  Future<void> load() async {
    final p = await SharedPreferences.getInstance();
    final t = p.getString(_kThemeMode);
    _themeMode = switch (t) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
    _onboarded = p.getBool(_kOnboarded) ?? false;
    _offlineMode = p.getBool(_kOffline) ?? false;
    _textScale = p.getDouble(_kTextScale) ?? 1.0;
    _languageCode = p.getString(_kLanguage) ?? 'en';
    notifyListeners();
  }

  Future<void> setTextScale(double scale) async {
    _textScale = scale;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setDouble(_kTextScale, scale);
  }

  Future<void> setLanguageCode(String code) async {
    _languageCode = code;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setString(_kLanguage, code);
  }

  Future<void> setThemeMode(ThemeMode m) async {
    _themeMode = m;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setString(_kThemeMode, switch (m) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    });
  }

  Future<void> markOnboarded() async {
    _onboarded = true;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setBool(_kOnboarded, true);
  }

  Future<void> setOfflineMode(bool v) async {
    _offlineMode = v;
    notifyListeners();
    final p = await SharedPreferences.getInstance();
    await p.setBool(_kOffline, v);
  }
}
