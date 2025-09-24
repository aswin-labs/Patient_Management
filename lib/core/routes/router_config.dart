import 'package:go_router/go_router.dart';
import 'package:patients_management/core/routes/route_constants.dart';
import 'package:patients_management/features/authentication/presentation/screens/login_screen.dart';
import 'package:patients_management/features/authentication/presentation/screens/splash_screen.dart';
import 'package:patients_management/features/patients/data/models/patient_model.dart';
import 'package:patients_management/features/patients/presentation/screens/home_screen.dart';
import 'package:patients_management/features/patients/presentation/screens/patient_register_screen.dart';
import 'package:patients_management/features/patients/presentation/screens/pdf_screen.dart';

final GoRouter appRouter = GoRouter(
  routes: [
    // ------------------ Splash ------------------
    GoRoute(path: '/', builder: (context, state) => const SplashScreen()),

    // Login
    GoRoute(
      path: '/login',
      name: RouteConstants.login,
      builder: (context, state) => const LoginScreen(),
    ),

    // Home Screen
    GoRoute(
      path: '/home',
      name: RouteConstants.home,
      builder: (context, state) => const HomeScreen(),
    ),

    // Patient Register
    GoRoute(
      path: '/patientRegister',
      name: RouteConstants.patientRegister,
      builder: (context, state) => const PatientRegisterScreen(),
    ),

     // Pdf Screen
    GoRoute(
      path: '/pdfScreen',
      name: RouteConstants.pdfScreen,
      builder: (context, state) {
        final patient = state.extra as PatientModel;
        return PdfScreen(patient: patient);
      } 
    ),
  ],
);
