import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/regression_model.dart';
import '../providers/prediction_provider.dart';

class PredictionForm extends StatefulWidget {
  const PredictionForm({Key? key}) : super(key: key);

  @override
  _PredictionFormState createState() => _PredictionFormState();
}

class _PredictionFormState extends State<PredictionForm> {
  final _formKey = GlobalKey<FormState>();
  final _roomsController = TextEditingController();
  final _bathroomController = TextEditingController();
  final _landsizeController = TextEditingController();
  final _yearBuiltController = TextEditingController();
  final _buildingAreaController = TextEditingController();
  final _lattitudeController = TextEditingController();
  final _longtitudeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Formulaire de Prédiction',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              
              _buildNumberField('Nombre de pièces', _roomsController),
              _buildNumberField('Nombre de salles de bain', _bathroomController),
              _buildNumberField('Taille du terrain', _landsizeController),
              _buildNumberField('Année de construction', _yearBuiltController),
              _buildNumberField('Surface bâtie', _buildingAreaController),
              _buildNumberField('Latitude', _lattitudeController),
              _buildNumberField('Longitude', _longtitudeController),
              
              const SizedBox(height: 20),
              
              Consumer<PredictionProvider>(
                builder: (context, provider, child) {
                  return Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: provider.isLoading ? null : _submitForm,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(vertical: 15),
                          ),
                          child: provider.isLoading
                              ? const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                                  ),
                                )
                              : const Text('Faire une Prédiction'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _resetForm,
                          child: const Text('Réinitialiser'),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNumberField(String label, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: Colors.grey[50],
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Ce champ est requis';
          }
          final num? number = num.tryParse(value);
          if (number == null) {
            return 'Veuillez entrer un nombre valide';
          }
          return null;
        },
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final request = RegressionRequest(
        Rooms: int.parse(_roomsController.text),
        Bathroom: int.parse(_bathroomController.text),
        Landsize: int.parse(_landsizeController.text),
        YearBuilt: int.parse(_yearBuiltController.text),
        BuildingArea: int.parse(_buildingAreaController.text),
        Lattitude: double.parse(_lattitudeController.text),
        Longtitude: double.parse(_longtitudeController.text),
      );

      Provider.of<PredictionProvider>(context, listen: false)
          .makePrediction(request);
    }
  }

  void _resetForm() {
    _formKey.currentState!.reset();
    _roomsController.clear();
    _bathroomController.clear();
    _landsizeController.clear();
    _yearBuiltController.clear();
    _buildingAreaController.clear();
    _lattitudeController.clear();
    _longtitudeController.clear();
  }

  @override
  void dispose() {
    _roomsController.dispose();
    _bathroomController.dispose();
    _landsizeController.dispose();
    _yearBuiltController.dispose();
    _buildingAreaController.dispose();
    _lattitudeController.dispose();
    _longtitudeController.dispose();
    super.dispose();
  }
}