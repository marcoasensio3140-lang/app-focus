import 'cronometro.dart';
import 'tecnicas_estudio.dart';
import 'package:flutter/material.dart';
import 'notas.dart'; 
import 'calendario.dart';

class OpcionesTarea extends StatelessWidget {
  final String nombreTarea;

  const OpcionesTarea({super.key, required this.nombreTarea});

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
              "FOCUS",
              style: TextStyle(
                color: Color(0xFFE1BEE7),
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),
            const Text(
              "Selecciona una opción:",
              style: TextStyle(
                color: Color(0xFFE1BEE7),
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 24),
            _buildOpcion(
              icono: Icons.psychology,
              texto: "TÉCNICAS",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TecnicasEstudioPage()),
                );
              },
            ),

            const SizedBox(height: 16),
            _buildOpcion(
              icono: Icons.timer,
              texto: "CRONÓMETRO",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const Cronometro()),
                );
              },
            ),

            const SizedBox(height: 16),
            _buildOpcion(
              icono: Icons.bar_chart,
              texto: "ESTADÍSTICAS",
            ),

            const SizedBox(height: 16),
            _buildOpcion(
              icono: Icons.note,
              texto: "NOTAS",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NotasPage()),
                );
              },
            ),

            const SizedBox(height: 16),
            _buildOpcion(
              icono: Icons.calendar_month,
              texto: "CALENDARIO",
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CalendarioNotasPage()),
                );
              },
            ),

          ],
        ),
      ),
    );
  }

  Widget _buildOpcion({required IconData icono, required String texto, VoidCallback? onTap}) {
    
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFCE93D8),
        minimumSize: const Size(double.infinity, 60),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Row(
        children: [
          Icon(icono, color: Colors.white),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              texto,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
        ],
      ),
    );
  }
}