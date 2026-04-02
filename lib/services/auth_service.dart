import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: ['email'],
  );

  static GoogleSignInAccount? _currentUser;

  static GoogleSignInAccount? get currentUser => _currentUser;
  static bool get isSignedIn => _currentUser != null;

  static Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedEmail = prefs.getString('google_email');
      if (savedEmail != null) {
        await _googleSignIn.signInSilently();
      }
    } catch (e) {
      debugPrint('Init error: $e');
    }
  }

  static Future<Map<String, dynamic>?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      
      if (googleUser == null) {
        return null; // User canceled
      }

      _currentUser = googleUser;

      // Save user info
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('google_email', googleUser.email);
      await prefs.setString('google_name', googleUser.displayName ?? '');
      await prefs.setBool('is_logged_in', true);

      return {
        'email': googleUser.email,
        'name': googleUser.displayName ?? '',
        'photo': googleUser.photoUrl,
        'id': googleUser.id,
      };
    } catch (e) {
      debugPrint('Google Sign In error: $e');
      return null;
    }
  }

  static Future<void> signOut() async {
    try {
      await _googleSignIn.signOut();
      _currentUser = null;

      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('google_email');
      await prefs.remove('google_name');
      await prefs.setBool('is_logged_in', false);
    } catch (e) {
      debugPrint('Sign out error: $e');
    }
  }

  static Future<bool> hasCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_logged_in') ?? false;
  }
}
