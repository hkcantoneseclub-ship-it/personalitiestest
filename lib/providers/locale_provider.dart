import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Manages the currently selected app language and whether the user has
/// completed the initial language-selection step.
class LocaleProvider extends ChangeNotifier {
  static const String _prefsKey = 'app_language_code';
  static const String defaultLanguage = 'zh_TW';

  String _languageCode = defaultLanguage;
  bool _hasSelectedLanguage = false;
  bool _isLoaded = false;

  String get languageCode => _languageCode;
  bool get hasSelectedLanguage => _hasSelectedLanguage;
  bool get isLoaded => _isLoaded;

  LocaleProvider() {
    _loadLanguage();
  }

  Future<void> _loadLanguage() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getString(_prefsKey);
      if (saved != null) {
        _languageCode = saved;
        _hasSelectedLanguage = true;
      }
    } catch (_) {
      // Ignore storage errors and fall back to defaults.
    } finally {
      _isLoaded = true;
      notifyListeners();
    }
  }

  Future<void> setLanguage(String code) async {
    _languageCode = code;
    _hasSelectedLanguage = true;
    notifyListeners();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefsKey, code);
    } catch (_) {
      // Ignore storage errors; the in-memory selection still works.
    }
  }
}
