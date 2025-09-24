import 'package:flutter/material.dart';
import 'package:patients_management/core/shared_widgets/common_button.dart';
import 'package:patients_management/core/shared_widgets/common_textfield.dart';
import 'package:patients_management/core/utils/extensions.dart';
import 'package:patients_management/core/utils/responsive.dart';
import 'package:patients_management/features/authentication/presentation/provider/auth_provider.dart';
import 'package:provider/provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Column(
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Image.asset(
                      'assets/login_background.png',
                      fit: BoxFit.cover,
                    ),
                    Image.asset('assets/logo.png', height: 80),
                  ],
                ),
                Padding(
                  padding: context.paddingHorizontal,
                  child: Column(
                    children: [
                      SizedBox(height: Responsive.height * 3),
                      Text(
                        "Login or register to book your appointments",
                        style: context.textTheme.headlineMedium,
                      ),
                      SizedBox(height: Responsive.height * 5),
                      CommonTextField(
                        controller: usernameController,
                        label: "Email",
                        hint: "Enter your email",
                      ),
                      SizedBox(height: Responsive.height * 3),
                      CommonTextField(
                        controller: passwordController,
                        label: "Password",
                        hint: "Enter your password",
                      ),
                      SizedBox(height: Responsive.height * 10),
                      CommonButton(
                        onPressed: () {
                          context.read<AuthProvider>().login(
                            context: context,
                            username: usernameController.text,
                            password: passwordController.text,
                          );
                        },
                        widget: Text("Login"),
                      ),
                      SizedBox(height: Responsive.height * 12),
                      RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: context.textTheme.bodySmall,
                          children: [
                            const TextSpan(
                              text:
                                  "By creating or logging into an account you are agreeing with our ",
                            ),
                            TextSpan(
                              text: "Terms and Conditions",
                              style: const TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const TextSpan(text: " and "),
                            TextSpan(
                              text: "Privacy Policy",
                              style: const TextStyle(
                                color: Colors.blue,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const TextSpan(text: "."),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
