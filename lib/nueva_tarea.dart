import 'package:flutter/material.dart';
import 'opciones_tareas.dart';

class PaginaNuevaTarea extends StatefulWidget {
  const PaginaNuevaTarea({super.key});

  @override
  State<PaginaNuevaTarea> createState() => _EstadoPaginaNuevaTarea();
}

class _EstadoPaginaNuevaTarea extends State<PaginaNuevaTarea> {
  final TextEditingController controladorTexto = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Nueva Tarea", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text(
              "Escribí el nombre de tu nueva tarea:",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: controladorTexto,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: "Ej: Matemática, Trabajo, etc.",
                hintStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: Colors.white12,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                String nombreTarea = controladorTexto.text.trim();
                if (nombreTarea.isNotEmpty) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OpcionesTarea(nombreTarea: nombreTarea),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE1BEE7),
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                "Confirmar",
                style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
              ),
            )
          ],
        ),
      ),
    );
  }
}
