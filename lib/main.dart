import 'package:flutter/material.dart';
import 'package:patients_management/core/routes/router_config.dart';
import 'package:patients_management/core/theme/theme.dart';
import 'package:patients_management/core/utils/providers.dart';
import 'package:patients_management/core/utils/responsive.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return OrientationBuilder(
          builder: (context, orientation) {
            Responsive().init(constraints, orientation);
            return MultiProvider(
              providers: getProviders(),
              child: MaterialApp.router(
                title: 'Patients Management',
                debugShowCheckedModeBanner: false,
                theme: AppTheme.lightTheme,
                routerConfig: appRouter,
              ),
            );
          },
        );
      },
    );
  }
}
