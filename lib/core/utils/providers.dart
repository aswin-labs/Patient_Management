import 'package:patients_management/features/authentication/presentation/provider/auth_provider.dart';
import 'package:patients_management/features/patients/presentation/provider/dropdown_provider.dart';
import 'package:patients_management/features/patients/presentation/provider/patients_provider.dart';
import 'package:patients_management/features/patients/presentation/provider/payment_provider.dart';
import 'package:patients_management/features/patients/presentation/provider/treatment_provider.dart';
import 'package:provider/provider.dart';

getProviders() {
  return [
    ChangeNotifierProvider(create: (_) => AuthProvider()),
    ChangeNotifierProvider(create: (_) => PatientsProvider()),
    ChangeNotifierProvider(create: (_) => DropdownProvider()),
    ChangeNotifierProvider(create: (_) => TreatmentProvider()),
    ChangeNotifierProvider(create: (_) => PaymentProvider()),
  ];
}
