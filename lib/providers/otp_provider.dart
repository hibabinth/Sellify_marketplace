import 'package:flutter/material.dart';
import 'package:sellify_app/providers/auth_provider1.dart';

class OTPProvider extends ChangeNotifier {
  final phoneController = TextEditingController();

  final List<TextEditingController> otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );

  final List<FocusNode> focusNodes = List.generate(6, (_) => FocusNode());

  bool otpSent = false;

  void moveFocus(int index, String value) {
    if (value.isNotEmpty && index < 5) {
      focusNodes[index + 1].requestFocus();
    } else if (value.isEmpty && index > 0) {
      focusNodes[index - 1].requestFocus();
    }
  }

  String get otp => otpControllers.map((e) => e.text).join();

  Future<bool> sendOTP(AuthProvider auth) async {
    if (phoneController.text.isEmpty) return false;

    final success = await auth.sendOTP(phoneController.text.trim());
    if (success) {
      otpSent = true;
      notifyListeners();
    }
    return success;
  }

  Future<bool> verifyOTP(AuthProvider auth) async {
    if (otp.length != 6) return false;

    return await auth.verifyOTP(phone: phoneController.text.trim(), token: otp);
  }

  void disposeAll() {
    phoneController.dispose();
    for (final c in otpControllers) {
      c.dispose();
    }
    for (final f in focusNodes) {
      f.dispose();
    }
  }
}
