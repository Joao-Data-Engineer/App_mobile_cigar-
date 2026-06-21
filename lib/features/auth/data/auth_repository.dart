import 'package:firebase_auth/firebase_auth.dart';

import '../../../core/constants/app_constants.dart';

class AuthRepository {
  AuthRepository(this._auth);

  final FirebaseAuth _auth;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  User? get currentUser => _auth.currentUser;

  Future<void> signInWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseError(e);
    }
  }

  Future<void> registerWithEmailPassword({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseError(e);
    }
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  String _mapFirebaseError(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return AppConstants.errorCredenciales;
      case 'email-already-in-use':
        return AppConstants.errorCorreoEnUso;
      case 'invalid-email':
        return AppConstants.errorCorreoInvalido;
      case 'weak-password':
        return AppConstants.errorContrasenaCorta;
      case 'network-request-failed':
        return AppConstants.errorRed;
      default:
        return AppConstants.errorGenerico;
    }
  }
}
