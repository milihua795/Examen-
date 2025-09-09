import 'package:flutter/material.dart';
import 'package:examen/catalogo/catalogo.dart'; // Importamos el catálogo

void main() {
  runApp(const MyApp());
}

/// Clase principal de la aplicación.
/// Es la raíz que inicializa todo el proyecto.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catálogo Virtual',
      debugShowCheckedModeBanner: false, // Oculta el banner de debug
      theme: ThemeData.dark(), // Tema oscuro
      home: const HomePage(), // Pantalla inicial
    );
  }
}

/// Pantalla de Inicio de la aplicación.
/// Muestra un mensaje de bienvenida y un botón para ingresar al catálogo.
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Inicio")), // Barra superior
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center, // Centra en pantalla
          children: [
            const Text(
              "Bienvenido a Zapatos y Más",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30), // Espacio entre texto y botón

            // Botón para ingresar al catálogo
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                    horizontal: 40, vertical: 15), // Botón grande
                backgroundColor: const Color.fromARGB(255, 255, 166, 209), // Color de fondo
                foregroundColor: Colors.white, // Texto blanco
                textStyle: const TextStyle(
                  fontSize: 18, fontWeight: FontWeight.bold), // Texto resaltado
              ),
              child: const Text("Ingresar Aquì"),
              onPressed: () {
                // Acción al presionar el botón: navegar al catálogo
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Catalogo()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
