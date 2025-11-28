import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/regression_model.dart';

class ApiService {
  static const String baseUrl = 'http://127.0.0.1:8000';
  static const String predictEndpoint = '/api/predict';

  Future<RegressionResponse> makePrediction(RegressionRequest request) async {
    try {
      print('🔄 Envoi de la requête à: $baseUrl$predictEndpoint');
      print('📦 Données envoyées: ${request.toJson()}');

      final response = await http.post(
        Uri.parse('$baseUrl$predictEndpoint'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: json.encode(request.toJson()), // ⚠️ Utilise toJson() ici
      ).timeout(const Duration(seconds: 10));

      print('📡 Réponse reçue - Status: ${response.statusCode}');
      print('📄 Body: ${response.body}');

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return RegressionResponse.fromJson(data);
      } else if (response.statusCode == 422) {
        final Map<String, dynamic> errorData = json.decode(response.body);
        throw Exception('Erreur de validation: ${errorData['detail']}');
      } else {
        throw Exception('Erreur API - Status: ${response.statusCode}');
      }
    } on http.ClientException catch (e) {
      print('❌ Erreur client: $e');
      throw Exception('Erreur de connexion: $e');
    } on FormatException catch (e) {
      print('❌ Erreur format JSON: $e');
      throw Exception('Erreur de format de données: $e');
    } catch (e) {
      print('❌ Erreur inattendue: $e');
      throw Exception('Erreur: $e');
    }
  }
}