import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/history_item.dart';

class StorageService {
  static const String _historyKey = 'visiolearn_history';
  static const String _studentKey = 'visiolearn_student';

  Future<List<HistoryItem>> getHistory() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final historyJson = prefs.getString(_historyKey);
      
      if (historyJson == null) return [];
      
      final List<dynamic> decoded = jsonDecode(historyJson);
      return decoded.map((item) => HistoryItem.fromJson(item)).toList();
    } catch (e) {
      print('Error loading history: $e');
      return [];
    }
  }

  Future<void> saveHistory(List<HistoryItem> history) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final encoded = jsonEncode(history.map((h) => h.toJson()).toList());
      await prefs.setString(_historyKey, encoded);
    } catch (e) {
      print('Error saving history: $e');
    }
  }

  Future<String?> getStudentName() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_studentKey);
    } catch (e) {
      print('Error loading student name: $e');
      return null;
    }
  }

  Future<void> saveStudentName(String name) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_studentKey, name);
    } catch (e) {
      print('Error saving student name: $e');
    }
  }

  Future<void> clearAll() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_historyKey);
      await prefs.remove(_studentKey);
    } catch (e) {
      print('Error clearing storage: $e');
    }
  }
}