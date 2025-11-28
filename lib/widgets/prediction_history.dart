import 'package:flutter/material.dart';
import '../providers/prediction_provider.dart';
import '../models/regression_model.dart'; // <- AJOUTEZ CET IMPORT

class PredictionHistoryWidget extends StatelessWidget {
  final PredictionProvider provider;

  const PredictionHistoryWidget({Key? key, required this.provider}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Historique des Prédictions',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                if (provider.predictionHistory.isNotEmpty)
                  TextButton(
                    onPressed: provider.clearHistory,
                    child: const Text(
                      'Effacer',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            
            if (provider.predictionHistory.isEmpty)
              const Center(
                child: Text(
                  'Aucune prédiction dans l\'historique',
                  style: TextStyle(color: Colors.grey),
                ),
              )
            else
              SizedBox(
                height: 200,
                child: ListView.builder(
                  itemCount: provider.predictionHistory.length,
                  itemBuilder: (context, index) {
                    final history = provider.predictionHistory.reversed.toList()[index];
                    return _buildHistoryItem(history, index);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildHistoryItem(PredictionHistory history, int index) {
  return Card(
    margin: const EdgeInsets.only(bottom: 8),
    child: ListTile(
      leading: CircleAvatar(
        backgroundColor: Colors.blue,
        child: Text(
          (provider.predictionHistory.length - index).toString(),
          style: const TextStyle(color: Colors.white),
        ),
      ),
      title: Text(
        'Prédiction: ${history.response.prediction.toStringAsFixed(2)}',
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
      subtitle: Text(
        // ⚠️ Utilisez les noms exacts de l'API
        'Pièces: ${history.request.Rooms} | SDB: ${history.request.Bathroom} | Surface: ${history.request.BuildingArea}',
      ),
      trailing: Text(
        _formatTime(history.timestamp),
        style: const TextStyle(color: Colors.grey, fontSize: 12),
      ),
    ),
  );
}

  String _formatTime(DateTime date) {
    return '${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }
}