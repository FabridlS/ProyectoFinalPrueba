import 'package:flutter/material.dart';
import 'package:aplicacion_prueba/services/auth_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthService _auth = AuthService();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          child: const Text("Ingresar"),
          onPressed: () async {
            final user = await _auth.signIn(
              _emailController.text.trim(),
              _passController.text.trim(),
            );
            if (user != null) {
              print("Login exitoso: ${user.email}");
              // Acá navegaremos al Home luego
            } else {
              print("Error al ingresar");
              // Acá podrías mostrar un SnackBar con el error
            }
          },
        ),
      ),
    );
  }
}