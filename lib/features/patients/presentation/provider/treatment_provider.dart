import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:patients_management/features/patients/data/models/selected_treatment_model.dart';
import 'package:patients_management/features/patients/data/models/treatment_model.dart';
import 'package:patients_management/features/patients/data/services/patient_services.dart';

class TreatmentProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<TreatmentModel> _treatments = [];
  List<TreatmentModel> get treatments => _treatments;

  /// Final selected treatments
  final List<SelectedTreatment> _selectedTreatments = [];
  List<SelectedTreatment> get selectedTreatments => _selectedTreatments;

  /// Fetch treatments
  Future<void> fetchTreatments() async {
    _isLoading = true;
    try {
      final response = await PatientServices().fetchTreatments();
      _treatments = (response.data['treatments'] as List<dynamic>)
          .map((json) => TreatmentModel.fromJson(json))
          .where((treatment) =>
              treatment.branches != null && treatment.branches!.isNotEmpty)
          .toList();
    } catch (e) {
      log("Error fetching treatments: $e");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  /// Add or update treatment
  void addOrUpdateSelectedTreatment(
    TreatmentModel treatment, {
    required int male,
    required int female,
  }) {
    final index =
        _selectedTreatments.indexWhere((t) => t.treatmentId == treatment.id);

    if (index >= 0) {
      // Update
      _selectedTreatments[index] = _selectedTreatments[index].copyWith(
        maleCount: male,
        femaleCount: female,
      );
    } else {
      // Add
      _selectedTreatments.add(
        SelectedTreatment(
          treatmentId: treatment.id!,
          treatmentName: treatment.name ?? "",
          maleCount: male,
          femaleCount: female,
        ),
      );
    }
    notifyListeners();
  }

  /// Remove treatment
  void removeSelectedTreatment(int treatmentId) {
    _selectedTreatments.removeWhere((t) => t.treatmentId == treatmentId);
    notifyListeners();
  }

  /// Comma-separated values for API
  String get selectedTreatmentIds =>
      _selectedTreatments.map((t) => t.treatmentId).join(",");

  String get selectedMaleCounts =>
      _selectedTreatments.map((t) => t.maleCount).join(",");

  String get selectedFemaleCounts =>
      _selectedTreatments.map((t) => t.femaleCount).join(",");
}
