import 'package:flutter/material.dart';
import 'mujeres.dart';
import 'caballeros.dart';

/// Clase principal del catálogo.
/// Usa pestañas (TabBar) para mostrar productos de Damas y Caballeros.
class Catalogo extends StatefulWidget {
  const Catalogo({super.key});

  @override
  State<Catalogo> createState() => _CatalogoState();
}

/// Estado de la clase Catalogo.
/// Aquí se controla la navegación entre pestañas.
class _CatalogoState extends State<Catalogo>
    with SingleTickerProviderStateMixin {
  
  // Controlador de las pestañas
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    // Se inicializa el controlador con 2 pestañas (Damas y Caballeros)
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    // Liberar recursos al cerrar el widget
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Estructura principal de la pantalla
      appBar: AppBar(
        title: const Text("Catálogo Virtual"), // Título superior
        centerTitle: true, // Centrar el título
        backgroundColor: const Color.fromARGB(255, 164, 26, 123), // Color de la barra superior

        // Pestañas en la parte inferior del AppBar
        bottom: TabBar(
          controller: _tabController, // Controlador de las pestañas
          tabs: const [
            // Pestaña para la sección de Damas
            Tab(icon: Icon(Icons.woman), text: "Damas"),
            // Pestaña para la sección de Caballeros
            Tab(icon: Icon(Icons.man), text: "Caballeros"),
          ],
        ),
      ),

      // Contenido que cambia al seleccionar cada pestaña
      body: TabBarView(
        controller: _tabController,
        children: const [
          Mujeres(),   // Página de productos para Damas
          Caballeros() // Página de productos para Caballeros
        ],
      ),

      // Botón inferior para regresar a la pantalla de inicio
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ElevatedButton.icon(
          onPressed: () {
            Navigator.pop(context); // Regresa a la pantalla anterior (Inicio)
          },
          icon: const Icon(Icons.home), // Icono de casa
          label: const Text("Regresar al inicio"), // Texto del botón
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 14), // Tamaño del botón
            backgroundColor: const Color.fromARGB(255, 183, 42, 133), // Color de fondo
            textStyle: const TextStyle(fontSize: 18), // Estilo del texto
          ),
        ),
      ),
    );
  }
}
