import 'package:flutter/foundation.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService extends ChangeNotifier {
  final _auth = FirebaseAuth.instance;
  final _google = GoogleSignIn();
  bool _signedIn = false;
  String? _displayName;

  bool get signedIn => _signedIn;
  String? get displayName => _displayName;

  Future<void> signInWithGoogle() async {
    final account = await _google.signIn();
    final auth = await account?.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: auth?.accessToken, idToken: auth?.idToken);
    await _auth.signInWithCredential(credential);
    await Future.delayed(const Duration(milliseconds: 400));
    _signedIn = true;
    _displayName = "Guest User";
    notifyListeners();
  }

  Future<void> signOut() async {
    await _auth.signOut();
    await Future.delayed(const Duration(milliseconds: 200));
    _signedIn = false;
    _displayName = null;
    notifyListeners();
  }
}
