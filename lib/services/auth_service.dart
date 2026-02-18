import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sellify_app/core/config/app_config.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  GoogleSignIn get _googleSignIn => GoogleSignIn(
    scopes: const ['email', 'profile'],
    serverClientId: AppConfig.googleServerClientId,
    clientId: AppConfig.googleClientId,
  );

  Future<AuthResponse> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
  }) {
    return _supabase.auth.signUp(
      email: email,
      password: password,
      data: {'full_name': fullName},
    );
  }

  Future<AuthResponse> signInWithEmail({
    required String email,
    required String password,
  }) {
    return _supabase.auth.signInWithPassword(email: email, password: password);
  }

  Future<AuthResponse?> signInWithGoogle() async {
    try {
      final googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;

      final googleAuth = await googleUser.authentication;
      if (googleAuth.idToken == null) return null;

      return await _supabase.auth.signInWithIdToken(
        provider: OAuthProvider.google,
        idToken: googleAuth.idToken!,
        accessToken: googleAuth.accessToken,
      );
    } catch (e) {
      throw Exception('Google sign-in failed: $e');
    }
  }

  Future<void> sendOTP(String phone) {
    return _supabase.auth.signInWithOtp(phone: phone);
  }

  Future<AuthResponse> verifyOTP({
    required String phone,
    required String token,
  }) {
    return _supabase.auth.verifyOTP(
      phone: phone,
      token: token,
      type: OtpType.sms,
    );
  }

  Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
    } catch (_) {}

    await _supabase.auth.signOut();
  }

  Future<void> resendConfirmationEmail(String email) {
    return _supabase.auth.resend(type: OtpType.signup, email: email);
  }
}
