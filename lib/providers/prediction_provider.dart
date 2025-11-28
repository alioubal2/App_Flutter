import 'package:flutter/foundation.dart';
import '../models/regression_model.dart';
import '../services/api_service.dart';
import '../services/storage_service.dart';

class PredictionProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();
  
  bool _isLoading = false;
  String? _error;
  double? _lastPrediction;
  List<PredictionHistory> _predictionHistory = [];

  bool get isLoading => _isLoading;
  String? get error => _error;
  double? get lastPrediction => _lastPrediction;
  List<PredictionHistory> get predictionHistory => _predictionHistory;

  PredictionProvider() {
    _loadHistory();
  }

  Future<void> _loadHistory() async {
    _predictionHistory = await _storageService.getPredictionHistory();
    notifyListeners();
  }

  Future<void> makePrediction(RegressionRequest request) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await _apiService.makePrediction(request);
      _lastPrediction = response.prediction;
      
      // Ajouter à l'historique
      final history = PredictionHistory(
        request: request,
        response: response,
        timestamp: DateTime.now(),
      );
      _predictionHistory.add(history);
      
      // Sauvegarder
      await _storageService.savePredictionHistory(_predictionHistory);
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }

  Future<void> clearHistory() async {
    _predictionHistory.clear();
    await _storageService.clearHistory();
    notifyListeners();
  }
}