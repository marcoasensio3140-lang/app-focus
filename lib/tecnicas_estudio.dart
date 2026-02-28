import 'package:flutter/material.dart';
import 'pomodoro.dart';

class TecnicasEstudioPage extends StatelessWidget {
  const TecnicasEstudioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.access_alarm, color: Colors.white),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Técnicas de estudio",
              style: TextStyle(
                color: Color(0xFFE1BEE7),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            _buildTechnique(
              context,
              icon: Icons.av_timer,
              title: "TÉCNICA POMODORO",
              subtitle: "estudia en intervalos",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PomodoroDetailPage()),
                );
              },
            ),
            const SizedBox(height: 16),
            _buildTechnique(
              context,
              icon: Icons.calendar_month,
              title: "BLOQUES DE TIEMPO",
              subtitle: "divide tu tarea",
            ),
            const SizedBox(height: 16),
            _buildTechnique(
              context,
              icon: Icons.grid_view,
              title: "MATRIZ DE EISENHOWER",
              subtitle: "prioriza tus tareas",
            ),
            const SizedBox(height: 16),
            _buildTechnique(
              context,
              icon: Icons.edit_note,
              title: "RECORDATORIO ACTIVO",
              subtitle: "recordar información",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTechnique(
      BuildContext context, {
        required IconData icon,
        required String title,
        required String subtitle,
        VoidCallback? onTap,
      }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFCE93D8),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: Colors.white),
            const SizedBox(width: 16),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  subtitle,
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
