import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageProvider extends ChangeNotifier {
  String _currentLanguage = 'en'; // 'en' or 'ms'
  
  String get currentLanguage => _currentLanguage;
  
  // Get the display language (what user sees in UI)
  String get displayLanguage => _currentLanguage;
  
  // Get the translation language (what gets translated to)
  String get translationLanguage => _currentLanguage == 'en' ? 'ms' : 'en';
  
  bool get isEnglishMode => _currentLanguage == 'en';
  bool get isMalayMode => _currentLanguage == 'ms';

  // Initialize and load saved preference
  Future<void> initialize() async {
    final prefs = await SharedPreferences.getInstance();
    _currentLanguage = prefs.getString('app_language') ?? 'en';
    notifyListeners();
  }

  // Toggle between English and Malay
  Future<void> toggleLanguage() async {
    _currentLanguage = _currentLanguage == 'en' ? 'ms' : 'en';
    await _saveLanguagePreference();
    notifyListeners();
  }

  // Set specific language
  Future<void> setLanguage(String languageCode) async {
    if (languageCode == 'en' || languageCode == 'ms') {
      _currentLanguage = languageCode;
      await _saveLanguagePreference();
      notifyListeners();
    }
  }

  // Save to persistent storage
  Future<void> _saveLanguagePreference() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_language', _currentLanguage);
  }

  // Get text in current display language
  String getText(String englishText, String malayText) {
    return _currentLanguage == 'en' ? englishText : malayText;
  }
}