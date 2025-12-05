import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

class UserProvider extends ChangeNotifier {
  final GoogleSignIn _googleSignIn = GoogleSignIn();
  GoogleSignInAccount? _currentUser;

  GoogleSignInAccount? get currentUser => _currentUser;
  bool get isSignedIn => _currentUser != null;

  Future<void> getCurrentUser() async {
    _currentUser = _googleSignIn.currentUser;
    if (_currentUser == null) {
      _currentUser = await _googleSignIn.signInSilently();
    }
    notifyListeners();
  }

  Future<void> signIn() async {
    try {
      final account = await _googleSignIn.signIn();
      if (account != null) {
        _currentUser = account;
        notifyListeners();
      }
    } catch (e) {
      print("Sign in error: $e");
    }
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    _currentUser = null;
    notifyListeners();
  }

  String? get userName => _currentUser?.displayName;
  String? get userEmail => _currentUser?.email;
  String? get userPhotoUrl => _currentUser?.photoUrl;
  String? get userId => _currentUser?.id;
}

