import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSettingsService extends ChangeNotifier {
  AppSettingsService._();
  static final AppSettingsService instance = AppSettingsService._();

  static const _keyOnboarding = 'onboarding_complete_v1';
  static const _keyLocale = 'locale_v1';

  bool _loaded = false;
  bool _onboardingComplete = false;
  Locale _locale = const Locale('vi');
  SharedPreferences? _prefs;
  Future<void>? _loadFuture;

  bool get isLoaded => _loaded;
  bool get isOnboardingComplete => _onboardingComplete;
  Locale get locale => _locale;

  Future<void> ensureLoaded() async {
    if (_loaded) return;
    _loadFuture ??= _load();
    await _loadFuture;
  }

  Future<void> _load() async {
    _prefs = await SharedPreferences.getInstance();
    _onboardingComplete = _prefs!.getBool(_keyOnboarding) ?? false;
    final code = _prefs!.getString(_keyLocale) ?? 'vi';
    _locale = Locale(code);
    _loaded = true;
    notifyListeners();
  }

  Future<void> setLocale(Locale locale) async {
    await ensureLoaded();
    _locale = locale;
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    _prefs = prefs;
    await prefs.setString(_keyLocale, locale.languageCode);
    notifyListeners();
  }

  Future<void> completeOnboarding() async {
    await ensureLoaded();
    _onboardingComplete = true;
    final prefs = _prefs ?? await SharedPreferences.getInstance();
    _prefs = prefs;
    await prefs.setBool(_keyOnboarding, true);
    notifyListeners();
  }
}
