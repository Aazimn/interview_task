import 'package:google_sign_in/google_sign_in.dart';

class GoogleSigninService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    scopes: [
      'email',
      'https://www.googleapis.com/auth/userinfo.profile',
    ],
  );

  Future<GoogleSignInAccount?> signinwithgoogle() async {
    try {
      return await _googleSignIn.signIn();
    } catch (e) {
      print("Google Sign-In Error: $e");
      return null;
    }
  }

  Future<bool> isSignIn() async {
    return await _googleSignIn.isSignedIn();
  }

  Future<void> logout() async {
    await _googleSignIn.signOut();
  }
}
