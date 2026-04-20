import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Stream para saber en tiempo real si el usuario está logueado o no
  Stream<User?> get user => _auth.authStateChanges();

  // Función de Login
  Future<User?> signIn(String email, String password) async {
    try {
      UserCredential result = await _auth.signInWithEmailAndPassword(
          email: email, password: password);
      return result.user;
    } catch (e) {
      print("Error en login: ${e.toString()}");
      return null;
    }
  }

  // Función de Logout
  Future signOut() async {
    await _auth.signOut();
  }
}