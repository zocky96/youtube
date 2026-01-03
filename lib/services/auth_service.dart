import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:youtube/services/storage_service.dart';

class AuthService {
  static final AuthService instance = AuthService._internal();
  AuthService._internal();

  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);

  GoogleSignInAccount? _currentUser;

  GoogleSignInAccount? get currentUser => _currentUser;

  Stream<GoogleSignInAccount?> get onUserChanged =>
      _googleSignIn.onCurrentUserChanged;

  /// Initialize and check if user is already signed in
  Future<void> init() async {
    // Listen to sign in state changes
    _googleSignIn.onCurrentUserChanged.listen((account) {
      _currentUser = account;
      if (account != null) {
        StorageService.instance.saveUserEmail(account.email);
      }
    });

    // Try to sign in silently with last used account
    try {
      await _googleSignIn.signInSilently();
    } catch (e) {
      debugPrint('Silent sign in failed: $e');
    }
  }

  /// Check if a user is currently signed in
  Future<bool> isSignedIn() async {
    return _googleSignIn.currentUser != null;
  }

  /// Get list of all Google accounts on the device
  /// Note: This requires user interaction - will show account picker
  Future<GoogleSignInAccount?> signIn() async {
    try {
      final account = await _googleSignIn.signIn();
      _currentUser = account;
      if (account != null) {
        await StorageService.instance.saveUserEmail(account.email);
      }
      return account;
    } catch (error) {
      debugPrint('Error signing in: $error');
      return null;
    }
  }

  /// Sign out the current user
  Future<void> signOut() async {
    await _googleSignIn.signOut();
    _currentUser = null;
    await StorageService.instance.clearUserData();
  }

  /// Disconnect (revoke access)
  Future<void> disconnect() async {
    await _googleSignIn.disconnect();
    _currentUser = null;
    await StorageService.instance.clearUserData();
  }
}
