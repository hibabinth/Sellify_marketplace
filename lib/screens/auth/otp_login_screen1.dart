import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sellify_app/core/constants/app_strings.dart';
import 'package:sellify_app/providers/auth_provider1.dart';
import 'package:sellify_app/screens/main_screen.dart';
import '../../providers/otp_provider.dart';
import '../../widgets/otp_input_box.dart';

class OTPLoginScreen extends StatelessWidget {
  const OTPLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => OTPProvider(),
      child: const _OTPView(),
    );
  }
}

class _OTPView extends StatelessWidget {
  const _OTPView();

  @override
  Widget build(BuildContext context) {
    final otp = context.watch<OTPProvider>();
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(color: Colors.black),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 40),

            const Icon(Icons.phone_android, size: 80, color: Colors.blue),

            const SizedBox(height: 32),

            Text(
              otp.otpSent
                  ? 'Enter OTP sent to ${otp.phoneController.text}'
                  : 'Enter phone number',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 32),

            if (!otp.otpSent) ...[
              TextField(
                controller: otp.phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  hintText: '+91XXXXXXXXXX',
                  prefixIcon: Icon(Icons.phone),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: auth.isLoading
                    ? null
                    : () async {
                        final success = await otp.sendOTP(auth);
                        if (!success && context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                auth.errorMessage ?? 'Failed to send OTP',
                              ),
                            ),
                          );
                        }
                      },
                child: const Text(AppStrings.sendOtp),
              ),
            ] else ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(6, (i) {
                  return OTPInputBox(
                    controller: otp.otpControllers[i],
                    focusNode: otp.focusNodes[i],
                    onChanged: (v) => otp.moveFocus(i, v),
                  );
                }),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: auth.isLoading
                    ? null
                    : () async {
                        final success = await otp.verifyOTP(auth);
                        if (success && context.mounted) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MainScreen(),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(auth.errorMessage ?? 'Invalid OTP'),
                            ),
                          );
                        }
                      },
                child: const Text(AppStrings.verifyOtp),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
