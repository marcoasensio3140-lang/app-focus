import 'inicio.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart'; //


class Login extends StatefulWidget {
  const Login({super.key});
  @override
  State<Login> createState() => _EstadoInicioSesion();

}
//verificamos que los campos se completen
class _EstadoInicioSesion extends State<Login> {

  final controladorCorreo = TextEditingController();
  final controladorContrasena = TextEditingController();

  void iniciarSesion() async {

  String email = controladorCorreo.text.trim();
  String password = controladorContrasena.text.trim();

  if (email.isNotEmpty && password.isNotEmpty) {
    //intentamos inciar sesion
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Inicio()),
      );

    } on FirebaseAuthException catch (e) {
      String mensaje = "Error desconocido";
      if (e.code == 'user-not-found') {
        mensaje = 'Usuario no encontrado';
      } else if (e.code == 'wrong-password') {
        mensaje = 'Contraseña incorrecta';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(mensaje)),
      );
    }
  } 
  else {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Por favor, completá todos los campos")),
    );
  }
}



  @override

  Widget build(BuildContext context) {

    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 50),
              const Icon(Icons.access_alarm, size: 80, color: Colors.white),
              const SizedBox(height: 16),
              const Text("FOCUS", textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white)),
              const SizedBox(height: 8),
              const Text("La app donde cada segundo cuenta", textAlign: TextAlign.center, style: TextStyle(color: Colors.white70)),
              const SizedBox(height: 40),

              TextField(
                controller: controladorCorreo,
                decoration: InputDecoration(
                  hintText: "Correo electrónico",
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),

              const SizedBox(height: 16),
              TextField(
                controller: controladorContrasena,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: "Contraseña",
                  fillColor: Colors.white,
                  filled: true,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: iniciarSesion,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text("Continuar"),
              ),
              const SizedBox(height: 10),
              
              Row(
                children: const [
                  Expanded(child: Divider(color: Colors.white54)),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Text("También", style: TextStyle(color: Colors.white70)),
                  ),
                  Expanded(child: Divider(color: Colors.white54)),
                ],
              ),
              const SizedBox(height: 10),
              ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.login, color: Colors.black),
                label: const Text("Continuar con Google", style: TextStyle(color: Colors.black)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
              ),

              const SizedBox(height: 16),
              const Center(child: Text("¿No tenés cuenta? ¡Registrate!", style: TextStyle(color: Colors.white))),
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  "Al continuar, aceptás nuestros Términos de servicio y Política de privacidad.",
                  style: TextStyle(color: Colors.white70, fontSize: 12),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}