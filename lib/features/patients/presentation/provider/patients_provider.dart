import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:patients_management/features/patients/data/models/patient_model.dart';
import 'package:patients_management/features/patients/data/services/patient_services.dart';

class PatientsProvider extends ChangeNotifier {
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  List<PatientModel> _patients = [];
  List<PatientModel> get patients => _patients;

  // Fetch all patients
  Future<void> fetchAllPatients() async {
    _isLoading = true;
    try {
      final response = await PatientServices().fetchAllPatients();
      if (response.statusCode == 200) {
        _patients =
            (response.data['patient'] as List<dynamic>)
                .map((json) => PatientModel.fromJson(json))
                .toList();
      }
    } catch (e) {
      log(e.toString());
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Register patient
  Future<void> registerPatient({
    required BuildContext context,
    required String name,
    required String executive,
    required String payment,
    required String phone,
    required String address,
    required double totalAmount,
    required double discountAmount,
    required double advanceAmount,
    required double balanceAmount,
    required String dateAndTime,
    required String treatments,
    required String male,
    required String female,
  }) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await PatientServices().registerPatient(
        name: name,
        executive: executive,
        payment: payment,
        phone: phone,
        address: address,
        totalAmount: totalAmount,
        discountAmount: discountAmount,
        advanceAmount: advanceAmount,
        balanceAmount: balanceAmount,
        dateAndTime: dateAndTime,
        treatments: treatments,
        male: male,
        female: female,
      );

      if (response.statusCode == 200) {
        // You can show a success message or navigate to another screen
        if (!context.mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Patient registered successfully!")),
        );
      } else {
        // Handle API errors
        if (!context.mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Failed to register patient.")));
      }
    } catch (e) {
      log("Register patient error: $e");
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("An error occurred. Please try again.")),
      );
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
