import 'package:flutter/material.dart';

void main() {
  runApp(const MiLibreriaApp());
}

class MiLibreriaApp extends StatelessWidget {
  const MiLibreriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Fruteria Emma',
      home: const PantallaPrincipal(),
    );
  }
}

class PantallaPrincipal extends StatelessWidget {
  const PantallaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Fruteria Emma",
          style: TextStyle(color: Color.fromARGB(255, 0, 0, 0), fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 231, 233, 166),
        actions: const [
          Icon(Icons.shopping_cart, color: Color.fromARGB(255, 0, 0, 0)),
          SizedBox(width: 20),
          Icon(Icons.payment, color: Color.fromARGB(255, 0, 0, 0)),
          SizedBox(width: 15),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              // Fila 1
              Expanded(
                child: Row(
                  children: [
                    crearContenedor("Manzanas", Colors.red[400]!),
                    crearContenedor("Plátanos", Colors.yellow[500]!),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Fila 2
              Expanded(
                child: Row(
                  children: [
                    crearContenedor("Uvas", Colors.purple[400]!),
                    crearContenedor("Naranjas", Colors.orange[600]!),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              // Fila 3
              Expanded(
                child: Row(
                  children: [
                    crearContenedor("Kiwis", Colors.green[500]!),
                    crearContenedor("Fresas", Colors.pinkAccent[400]!),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Función reutilizable para crear los contenedores
  Widget crearContenedor(String texto, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 12.0),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 8,
              offset: const Offset(4, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            texto,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              color: Color.fromARGB(255, 0, 0, 0),
              shadows: [Shadow(blurRadius: 3, color: Colors.black38)],
            ),
          ),
        ),
      ),
    );
  }
}
