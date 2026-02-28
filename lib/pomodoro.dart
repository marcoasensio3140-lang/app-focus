import 'package:flutter/material.dart';

class PomodoroDetailPage extends StatelessWidget {
  const PomodoroDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text(
          'TÉCNICA POMODORO',
          style: TextStyle(color: Colors.purpleAccent),
        ),
        centerTitle: true,
        leading: const BackButton(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CENTRAR ÍCONO Y TÍTULO
            Center(
              child: Column(
                children: const [
                  Icon(Icons.access_time, color: Colors.white, size: 64),
                  SizedBox(height: 16),
                  Text(
                    "TÉCNICA POMODORO",
                    style: TextStyle(
                      color: Colors.purpleAccent,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // RESTO DEL CONTENIDO NORMAL
            const Text(
              "Descripción",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "La técnica pomodoro consiste en estudiar en intervalos de tiempo (pomodoros) separados por pausas cortas. "
                  "Es ideal para mantener la concentración y evitar la fatiga mental.",
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 24),
            const Text(
              "¿CÓMO SE USA?",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "1. Elige una tarea\n"
                  "2. Configura el temporizador (25 minutos)\n"
                  "3. Estudia sin interrupciones\n"
                  "4. Toma un descanso de 5 minutos\n"
                  "5. Cada 4 pomodoros, toma un descanso largo (15-30 min)",
              style: TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
