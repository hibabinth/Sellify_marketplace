import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sellify_app/core/constants/app_strings.dart';
import 'package:sellify_app/providers/auth_provider1.dart';
import 'package:sellify_app/screens/auth/login_screen1.dart';
import 'package:sellify_app/screens/main_screen.dart';
import '../../providers/signup_provider.dart';
import '../../widgets/social_button.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => SignUpProvider(),
      child: const _SignUpView(),
    );
  }
}

class _SignUpView extends StatelessWidget {
  const _SignUpView();

  @override
  Widget build(BuildContext context) {
    final signUp = context.watch<SignUpProvider>();
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: signUp.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  AppStrings.createAccount,
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 32),

                /// Name
                TextFormField(
                  controller: signUp.nameController,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.person),
                    hintText: 'Full Name',
                  ),
                  validator: (v) =>
                      v!.isEmpty ? 'Please enter your name' : null,
                ),

                const SizedBox(height: 16),

                /// Email
                TextFormField(
                  controller: signUp.emailController,
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Icons.email),
                    hintText: 'Email',
                  ),
                  validator: (v) => v!.contains('@') ? null : 'Invalid email',
                ),

                const SizedBox(height: 16),

                /// Password
                TextFormField(
                  controller: signUp.passwordController,
                  obscureText: signUp.obscurePassword,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.lock),
                    hintText: 'Password',
                    suffixIcon: IconButton(
                      icon: Icon(
                        signUp.obscurePassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: signUp.togglePassword,
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                /// Confirm Password
                TextFormField(
                  controller: signUp.confirmPasswordController,
                  obscureText: signUp.obscureConfirmPassword,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.lock),
                    hintText: 'Confirm Password',
                    suffixIcon: IconButton(
                      icon: Icon(
                        signUp.obscureConfirmPassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: signUp.toggleConfirmPassword,
                    ),
                  ),
                  validator: (v) => v != signUp.passwordController.text
                      ? 'Passwords do not match'
                      : null,
                ),

                const SizedBox(height: 32),

                /// Sign Up Button
                ElevatedButton(
                  onPressed: auth.isLoading
                      ? null
                      : () async {
                          final success = await signUp.signUp(auth);

                          if (!context.mounted) return;

                          if (success) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const LoginScreen(),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(auth.errorMessage ?? 'Failed'),
                              ),
                            );
                          }
                        },
                  child: auth.isLoading
                      ? const CircularProgressIndicator()
                      : const Text(AppStrings.signUp),
                ),

                const SizedBox(height: 24),

                /// Social Buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialButton(
                      icon: Icons.g_mobiledata,
                      onTap: () async {
                        final success = await auth.signInWithGoogle();
                        if (success && context.mounted) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MainScreen(),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
