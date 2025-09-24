import 'package:firebase_auth/firebase_auth.dart';
import 'package:ruralconx/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  @override
  Future<User?> signIn(String email, String? password) async {
    UserCredential credential = await _auth.signInWithEmailAndPassword(email: email, password: password!);
    return credential.user;
  }

  @override
  Future<UserCredential> signUp(String? email, String? password) async {
    UserCredential credential = await _auth.createUserWithEmailAndPassword(email: email!, password: password!);
    credential.user!.sendEmailVerification();
    return credential;
  }

  @override
  Future<bool> signOut() async {
    await _auth.signOut();
    return true;
  }

}