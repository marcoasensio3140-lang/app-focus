import 'package:flutter/material.dart';

class NotasPage extends StatefulWidget {
  const NotasPage({super.key});

  @override
  State<NotasPage> createState() => _NotasPageState();
}

class _NotasPageState extends State<NotasPage> {
  final List<Map<String, dynamic>> _notas = [];

//funcion para agregar una nueva nota con titulo
  void _agregarNota() {
    String titulo = '';

//formulario pequeño
    showDialog(

      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black,
        title: const Text('Nueva Nota', style: TextStyle(color: Colors.white)),
        content: TextField(
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
              hintText: 'Nombre del tema', hintStyle: TextStyle(color: Colors.grey)),
          onChanged: (value) => titulo = value,
        ),
        actions: [
          TextButton(
            onPressed: () {
              
              if (titulo.trim().isNotEmpty) {

                setState(() {
                  _notas.add({'titulo': titulo, 'items': <String>[]});
                });
              }
              Navigator.pop(context);
            },
            child: const Text('Agregar', style: TextStyle(color: Colors.purpleAccent)),
          ),
        ],
      ),
    );
  }

  void _agregarItem(int index) {
    String item = '';

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black,
        title: const Text('Agregar contenido', style: TextStyle(color: Colors.white)),
        content: TextField(
          autofocus: true,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
              hintText: 'Escribí el contenido...', hintStyle: TextStyle(color: Colors.grey)),
          onChanged: (value) => item = value,
        ),
        actions: [
          TextButton(
            onPressed: () {
              if (item.trim().isNotEmpty) {
                setState(() {
                  _notas[index]['items'].add(item);
                });
              }
              Navigator.pop(context);
            },
            child: const Text('Guardar', style: TextStyle(color: Colors.purpleAccent)),
          ),
        ],
      ),
    );
  }

  void _eliminarItem(int notaIndex, int itemIndex) {
    setState(() {
      _notas[notaIndex]['items'].removeAt(itemIndex);
    });
  }

  void _eliminarNota(int index) {
    setState(() {
      _notas.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('NOTAS:', style: TextStyle(color: Colors.purpleAccent, fontWeight: FontWeight.bold)),
        centerTitle: true,
        leading: BackButton(color: Colors.white),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.track_changes, color: Colors.white),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            ElevatedButton.icon(
              onPressed: _agregarNota,
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text('AGREGAR NOTA', style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFCE93D8),
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
        Expanded(
          child: ListView.builder(
            itemCount: _notas.length,
              itemBuilder: (_, index) {
                
                final nota = _notas[index];
                  return GestureDetector(
                    onLongPress: () => _eliminarNota(index),
                    child: Card(
                      color: const Color(0xFFCE93D8),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      margin: const EdgeInsets.symmetric(vertical: 8),
                      child: ListTile(
                        title: Text(nota['titulo'], style: const TextStyle(fontWeight: FontWeight.bold)),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          
                          children: [
                            
                            for (int i = 0; i < nota['items'].length; i++)
                              ListTile(
                                contentPadding: EdgeInsets.zero,
                                title: Text('${i + 1}. ${nota['items'][i]}', style: const TextStyle(color: Colors.white)),
                                onLongPress: () => _eliminarItem(index, i),
                              ),
                          ],
                        ),

                        trailing: IconButton(
                          icon: const Icon(Icons.add, color: Colors.white),
                          onPressed: () => _agregarItem(index),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}


