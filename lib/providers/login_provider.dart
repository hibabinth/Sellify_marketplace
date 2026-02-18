import 'package:flutter/material.dart';
import 'package:sellify_app/providers/auth_provider1.dart';

class LoginProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool obscurePassword = true;

  void togglePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  Future<bool> loginWithEmail(AuthProvider authProvider) async {
    if (!formKey.currentState!.validate()) return false;

    return await authProvider.signInWithEmail(
      email: emailController.text.trim(),
      password: passwordController.text,
    );
  }

  Future<bool> loginWithGoogle(AuthProvider authProvider) async {
    return await authProvider.signInWithGoogle();
  }

  void disposeControllers() {
    emailController.dispose();
    passwordController.dispose();
  }
}
