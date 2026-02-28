import 'package:flutter/material.dart';
import 'dart:async';

class Cronometro extends StatefulWidget {
  const Cronometro({super.key});

  @override
  State<Cronometro> createState() => _CronometroState();
}
//Estado del widget Cronometro
class _CronometroState extends State<Cronometro> {
  int selMin = 25;
  Duration tiempoRestante = const Duration(minutes: 25);
  Timer? timer;
  bool enMarcha = false;
  bool pausado = false;

  List<String> notas = [];
  final TextEditingController notaController = TextEditingController();
  final TextEditingController tiempoManualController = TextEditingController(text: '25');

//Inicia o reanuda el cronometro
  void iniciar() {
    
    if (pausado) {
      timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
      setState(() {
        enMarcha = true;
        pausado = false;
      });
      return;
    }

    final entradaManual = int.tryParse(tiempoManualController.text);
    //convierte el texto en un entero es decir si el usuario escribe hola esto va a devolver un null
    //tryParse convierte una cadena de tipo String en un numero
    if (entradaManual != null && entradaManual > 0) {
      selMin = entradaManual;
    }

    setState(() {//actualiza el estado del widget con nuevos valores 
      tiempoRestante = Duration(minutes: selMin);//reinicia el tiemp restante del temporizador
      enMarcha = true;
      pausado = false;
    });

    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

//se ejecuta cada segundo 
  void _tick() {
    if (tiempoRestante.inSeconds > 0) {
      setState(() {
        tiempoRestante -= const Duration(seconds: 1);
      });
    } else {
      timer?.cancel();
      setState(() {
        enMarcha = false;
      });
    }
  }

  void pausar() {
    timer?.cancel();//si el timer no es nulo, cancelado
    setState(() {
      enMarcha = false;
      pausado = true;
    });
  }


  void reiniciar() {
    timer?.cancel();
    setState(() {
      tiempoRestante = Duration(minutes: selMin);
      enMarcha = false;
    });
  }

  void finalizar() {
    timer?.cancel();
    setState(() {
      tiempoRestante = Duration.zero;
      enMarcha = false;
    });
  }

//rellena con 0 a su izquierda si tiene menos de 2 caracteres


  String formatoTiempo(Duration d) {

    String dos(int n) => n.toString().padLeft(2, '0');
    
    return "${dos(d.inMinutes)}:${dos(d.inSeconds % 60)}";
  }

 //botones reutilizables de accion


  Widget _botonAccion(String texto, VoidCallback accion) {

    return ElevatedButton(
      onPressed: accion,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFCE93D8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),

      child: Text(texto, style: const TextStyle(color: Colors.white)),
    );
  }
//construccion visual del widget
  @override
  Widget build(BuildContext context) {

    final intervalosDisponibles = List.generate(24, (i) => (i + 1) * 5);
    
    if (!intervalosDisponibles.contains(selMin)) {
      selMin = intervalosDisponibles.first;
    }

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),//cuando se presione el boton cerra la pantalla y volve a la anterior
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),

        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<int>(

                      dropdownColor: Colors.black,
                      value: selMin,
                      items: intervalosDisponibles.map((min) {
                        return DropdownMenuItem<int>(
                          value: min,
                          child: Text(
                            "$min min",
                            style: const TextStyle(color: Colors.white),
                          ),
                        );
                      }).toList(),
                      decoration: InputDecoration(
                        labelText: "Intervalo",
                        labelStyle: const TextStyle(color: Colors.white),
                        filled: true,
                        fillColor: Colors.grey[850],
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onChanged: (value) {
                       
                        if (value != null) {
                          setState(() {
                            selMin = value;
                            tiempoRestante = Duration(minutes: value);
                          });
                        }
                      },

                    ),
                  ),
                  const SizedBox(width: 16),

                  Expanded(
                    
                      child: TextField(
                      controller: tiempoManualController,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Colors.white),
                    
                      decoration: InputDecoration(
                        labelText: "Manual",
                        labelStyle: const TextStyle(color: Colors.white),
                        filled: true,
                        fillColor: Colors.grey[850],
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    
                      onSubmitted: (value) {
                        final mins = int.tryParse(value);
                        
                        if (mins != null && mins > 0) {
                          setState(() {
                            selMin = mins;
                            tiempoRestante = Duration(minutes: mins);
                          });
                        }
                      },
                    ),
                  ),
                ],
              ),

              //muestra el tiempo restante
              const SizedBox(height: 24),
              Text(
                formatoTiempo(tiempoRestante),
                style: const TextStyle(
                  fontSize: 48,
                  color: Color(0xFFCE93D8),
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _botonAccion("Pausar", pausar),
                  _botonAccion("Reiniciar", reiniciar),
                  _botonAccion("Fin", finalizar),
                ],
              ),
              const SizedBox(height: 24),
               //titulo de notas
              Align(
                alignment: Alignment.centerLeft,
                child: Text("Notas:", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              //lista de notas con scroll
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                width: double.infinity,
                height: MediaQuery.of(context).size.height * 0.3, // alto máximo para el contenedor
                
                decoration: BoxDecoration(
                  color: const Color(0xFFCE93D8),
                  borderRadius: BorderRadius.circular(12),
                ),
                
                child: Scrollbar(
                thumbVisibility: true, //Esto hace que la barra sea visible siempre
                thickness: 6, //grosor de la barra
                radius: const Radius.circular(8),

                  child: ListView.builder(

                    itemCount: notas.length,
                    itemBuilder: (context, index) {
                      return ListTile(

                        contentPadding: EdgeInsets.zero,
                        title: Text(
                          "${index + 1}. ${notas[index]}",
                          style: const TextStyle(color: Colors.white),
                        ),

                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.white),
                          onPressed: () {
                            setState(() {
                              notas.removeAt(index);
                            });
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),

              //campo para escribir nuevas notas
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: notaController,
                      style: const TextStyle(color: Colors.white),
                      
                      decoration: InputDecoration(
                      
                        hintText: "Agregar nota...",
                        hintStyle: const TextStyle(color: Colors.white60),
                        filled: true,
                        fillColor: Colors.grey[800],
                        border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    icon: const Icon(Icons.send, color: Colors.white),
                    onPressed: () {
                      if (notaController.text.trim().isNotEmpty) {
                        setState(() {
                          notas.add(notaController.text.trim());
                          notaController.clear();
                        });
                      }
                    },
                  )
                ],
              )
            ],
          ),
        ),
      ),

      //boton flotante de iniciar/pausar

      floatingActionButton: FloatingActionButton(
        onPressed: enMarcha ? pausar : iniciar,
        backgroundColor: const Color(0xFFCE93D8),
        child: Icon(enMarcha ? Icons.pause : Icons.play_arrow, color: Colors.white),
      ),
    );
  }
}