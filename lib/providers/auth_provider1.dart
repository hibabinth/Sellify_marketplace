import 'package:flutter/material.dart';
import 'package:sellify_app/main.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';

import '../services/auth_service.dart';
import '../providers/wishlist_provider.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  final SupabaseClient _supabase = Supabase.instance.client;

  User? _user;
  bool _isLoading = false;
  String? _errorMessage;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _user != null;

  AuthProvider() {
    _initAuthListener();
  }

  void _initAuthListener() {
    _user = _supabase.auth.currentUser;

    _supabase.auth.onAuthStateChange.listen((data) async {
      final previousUserId = _user?.id;
      final newUser = data.session?.user;

      if (previousUserId != newUser?.id) {
        final context = navigatorKey.currentContext; // from main.dart

        if (context != null) {
          final wishlist = Provider.of<WishlistProvider>(
            context,
            listen: false,
          );

          wishlist.clear();

          if (newUser != null) {
            await wishlist.loadWishlist();
          }
        }
      }

      _user = newUser;
      notifyListeners();
    });
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void _setError(String? message) {
    _errorMessage = message;
    notifyListeners();
  }

  Future<bool> signUpWithEmail({
    required String email,
    required String password,
    required String fullName,
  }) async {
    try {
      _setLoading(true);
      _setError(null);

      final response = await _authService.signUpWithEmail(
        email: email,
        password: password,
        fullName: fullName,
      );

      _setLoading(false);
      return response.user != null;
    } on AuthException catch (e) {
      _setLoading(false);
      _setError(e.message);
      return false;
    }
  }

  Future<bool> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      _setLoading(true);
      _setError(null);

      final response = await _authService.signInWithEmail(
        email: email,
        password: password,
      );

      final context = navigatorKey.currentContext;
      if (context != null && response.user != null) {
        await Provider.of<WishlistProvider>(
          context,
          listen: false,
        ).loadWishlist();
      }

      _setLoading(false);
      return response.user != null;
    } on AuthException catch (e) {
      _setLoading(false);
      _setError(e.message);
      return false;
    }
  }

  Future<bool> signInWithGoogle() async {
    try {
      _setLoading(true);
      _setError(null);

      final response = await _authService.signInWithGoogle();

      final context = navigatorKey.currentContext;
      if (context != null && response?.user != null) {
        await Provider.of<WishlistProvider>(
          context,
          listen: false,
        ).loadWishlist();
      }

      _setLoading(false);
      return response?.user != null;
    } on AuthException catch (e) {
      _setLoading(false);
      _setError(e.message);
      return false;
    }
  }

  Future<bool> sendOTP(String phone) async {
    try {
      _setLoading(true);
      _setError(null);

      if (!phone.startsWith('+')) {
        _setError('Phone number must include country code');
        _setLoading(false);
        return false;
      }

      await _authService.sendOTP(phone);

      _setLoading(false);
      return true;
    } on AuthException catch (e) {
      _setLoading(false);
      _setError(e.message);
      return false;
    }
  }

  Future<bool> verifyOTP({required String phone, required String token}) async {
    try {
      _setLoading(true);
      _setError(null);

      final response = await _authService.verifyOTP(phone: phone, token: token);

      final context = navigatorKey.currentContext;
      if (context != null && response.user != null) {
        await Provider.of<WishlistProvider>(
          context,
          listen: false,
        ).loadWishlist();
      }

      _setLoading(false);
      return response.user != null;
    } on AuthException catch (e) {
      _setLoading(false);
      _setError(e.message);
      return false;
    }
  }

  Future<void> signOut() async {
    final context = navigatorKey.currentContext;

    if (context != null) {
      Provider.of<WishlistProvider>(context, listen: false).clear();
    }

    await _authService.signOut();
  }

  Future<bool> resendConfirmationEmail(String email) async {
    try {
      _setLoading(true);
      await _authService.resendConfirmationEmail(email);
      _setLoading(false);
      return true;
    } catch (e) {
      _setLoading(false);
      _setError(e.toString());
      return false;
    }
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
