import 'package:firebase_auth/firebase_auth.dart';

import '../contract/services.dart';

class FirebaseAuthService implements AuthService {
  final FirebaseAuth _auth;
  FirebaseAuthService({FirebaseAuth? auth})
    : _auth = auth ?? FirebaseAuth.instance;
  @override
  String? get currentEmail => _auth.currentUser?.email;
  Future<void> _attempt(Future<void> Function() action) async {
    try {
      await action();
    } on FirebaseAuthException catch (e) {
      throw AuthFailure(e.message ?? e.code);
    }
  }

  @override
  Future<void> signIn(String email, String password) => _attempt(
    () => _auth.signInWithEmailAndPassword(email: email, password: password),
  );
  @override
  Future<void> register(String email, String password) => _attempt(
    () =>
        _auth.createUserWithEmailAndPassword(email: email, password: password),
  );
  @override
  Future<void> signOut() => _attempt(_auth.signOut);
}
