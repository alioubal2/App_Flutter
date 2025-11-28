// Regression Request Model - DOIT CORRESPONDRE À RegressionRequest de FastAPI
class RegressionRequest {
  final int Rooms;        // ⚠️ Attention à la casse (majuscule)
  final int Bathroom;
  final int Landsize;
  final int YearBuilt;
  final int BuildingArea;
  final double Lattitude;
  final double Longtitude;

  RegressionRequest({
    required this.Rooms,
    required this.Bathroom,
    required this.Landsize,
    required this.YearBuilt,
    required this.BuildingArea,
    required this.Lattitude,
    required this.Longtitude,
  });

  Map<String, dynamic> toJson() {
    return {
      'Rooms': Rooms,        // ⚠️ Même noms exacts que dans FastAPI
      'Bathroom': Bathroom,
      'Landsize': Landsize,
      'YearBuilt': YearBuilt,
      'BuildingArea': BuildingArea,
      'Lattitude': Lattitude,
      'Longtitude': Longtitude,
    };
  }

  // Méthode pour la désérialisation
  factory RegressionRequest.fromMap(Map<String, dynamic> map) {
    return RegressionRequest(
      Rooms: map['Rooms'] as int,
      Bathroom: map['Bathroom'] as int,
      Landsize: map['Landsize'] as int,
      YearBuilt: map['YearBuilt'] as int,
      BuildingArea: map['BuildingArea'] as int,
      Lattitude: (map['Lattitude'] as num).toDouble(),
      Longtitude: (map['Longtitude'] as num).toDouble(),
    );
  }
}

// Regression Response Model - DOIT CORRESPONDRE À RegressionResponse de FastAPI
class RegressionResponse {
  final double prediction;    // ⚠️ "prediction" en minuscule

  RegressionResponse({required this.prediction});

  factory RegressionResponse.fromJson(Map<String, dynamic> json) {
    return RegressionResponse(
      prediction: (json['prediction'] as num).toDouble(),
    );
  }

  // Méthode pour la sérialisation
  Map<String, dynamic> toMap() {
    return {
      'prediction': prediction,
    };
  }
}

// Prediction History Model
class PredictionHistory {
  final RegressionRequest request;
  final RegressionResponse response;
  final DateTime timestamp;

  PredictionHistory({
    required this.request,
    required this.response,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'request': request.toJson(),
      'response': response.toMap(),
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory PredictionHistory.fromJson(Map<String, dynamic> json) {
    return PredictionHistory(
      request: RegressionRequest.fromMap(json['request']),
      response: RegressionResponse.fromJson(json['response']),
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }
}