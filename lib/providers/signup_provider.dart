import 'package:flutter/material.dart';
import 'package:sellify_app/providers/auth_provider1.dart';

class SignUpProvider extends ChangeNotifier {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  void togglePassword() {
    obscurePassword = !obscurePassword;
    notifyListeners();
  }

  void toggleConfirmPassword() {
    obscureConfirmPassword = !obscureConfirmPassword;
    notifyListeners();
  }

  Future<bool> signUp(AuthProvider authProvider) async {
    if (!formKey.currentState!.validate()) return false;

    return await authProvider.signUpWithEmail(
      email: emailController.text.trim(),
      password: passwordController.text,
      fullName: nameController.text.trim(),
    );
  }

  void disposeControllers() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
  }
}
