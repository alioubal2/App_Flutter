import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/regression_model.dart';

class StorageService {
  static const String _historyKey = 'prediction_history';

  Future<void> savePredictionHistory(List<PredictionHistory> history) async {
    final prefs = await SharedPreferences.getInstance();
    final historyJson = history.map((h) => h.toJson()).toList();
    await prefs.setString(_historyKey, json.encode(historyJson));
  }

  Future<List<PredictionHistory>> getPredictionHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyJson = prefs.getString(_historyKey);
    
    if (historyJson != null) {
      try {
        final List<dynamic> historyList = json.decode(historyJson);
        return historyList.map((h) => PredictionHistory.fromJson(h)).toList();
      } catch (e) {
        print('Error loading history: $e');
        return [];
      }
    }
    
    return [];
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_historyKey);
  }
}