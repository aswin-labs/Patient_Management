import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:patients_management/core/services/api_services.dart';
import 'package:patients_management/core/utils/api_urls.dart';

class PatientServices {
  // Fetch patients list
  Future<Response> fetchAllPatients() async {
    final response = await ApiServices.get(ApiUrls.patientList);
    return response;
  }

  // Fetch treatments
  Future<Response> fetchTreatments() async {
    final response = await ApiServices.get(ApiUrls.treatmentList);
    return response;
  }

  // Register Patient
  Future<Response> registerPatient({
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
    final formData = {
      "name": name,
      "executive": executive,
      "payment": payment,
      "phone": phone,
      "address": address,
      "total_amount": totalAmount,
      "discount_amount": discountAmount,
      "advance_amount": advanceAmount,
      "balance_amount": balanceAmount,
      "date_nd_time": dateAndTime,
      "branch": " ",
      "id": " ",
      "treatments": treatments,
      "male": male,
      "female": female,
    };
    log(formData.toString());
    final response = await ApiServices.post(
      ApiUrls.patientRegister,
      formData,
      isFormData: true,
    );
    return response;
  }
}
