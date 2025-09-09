import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class Mujeres extends StatefulWidget {
  const Mujeres({super.key});

  @override
  State<Mujeres> createState() => _MujeresState();
}

class _MujeresState extends State<Mujeres> {
  String description = "Descripción del producto...";

  @override
  void initState() {
    super.initState();
    loadDescription();
  }

  Future<void> loadDescription() async {
    String text = await rootBundle.loadString("assets/damas.txt");
    setState(() {
      description = text;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(
              "assets/images/tacon.jpg",
              height: 180,
              width: 150,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Text(
              description,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.justify,
            ),
          ),
        ],
      ),
    );
  }
}
