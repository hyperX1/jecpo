import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:jecpoapp/exports.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';

class SocialAuthService {
  static final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email']);
  static final FacebookAuth _facebookAuth = FacebookAuth.instance;
  static final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  static Future<GoogleSignInAccount?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      return googleUser;
    } catch (e) {
      AppSnackBar.showErrorMessage('Error signing in with Google: $e');
      print('Error signing in with Google: $e');
      return null;
    }
  }

  static Future<dynamic> signInWithApple() async {
    try {
      AppleAuthProvider appleProvider = AppleAuthProvider();
      appleProvider = appleProvider.addScope('email').addScope('name');
      final credential =
          await _firebaseAuth.signInWithProvider(appleProvider);
      return credential;
    } catch (e) {
      print("ERROR ${e.toString()}");
      return null;
    }
  }

  static Future<Map<String, dynamic>?> signInWithFacebook() async {
    try {
      final LoginResult result =
      await _facebookAuth.login(loginBehavior: LoginBehavior.dialogOnly);

      switch (result.status) {
        case LoginStatus.success:
          return await _facebookAuth.getUserData();

        case LoginStatus.cancelled:
          throw "Login Cancelled";

        default:
          throw "Login Failed";
      }
    } catch (e) {
      rethrow;
    }
  }

  static Future<void> signOut() async {
    try {
      if (await _googleSignIn.isSignedIn()) {
        await _googleSignIn.signOut();
      }
      await Future.wait([
      _facebookAuth.logOut(),
        _firebaseAuth.signOut()
      ]);
    } catch (e) {
      AppSnackBar.showErrorMessage('Error in signing out: $e');
    }
  }
}
