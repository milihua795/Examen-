import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

class Caballeros extends StatefulWidget {
  const Caballeros({super.key});

  @override
  State<Caballeros> createState() => _CaballerosState();
}

class _CaballerosState extends State<Caballeros> {
  String description = "Descripción del producto...";

  @override
  void initState() {
    super.initState();
    loadDescription();
  }

  Future<void> loadDescription() async {
    String text = await rootBundle.loadString("assets/caballeros.txt");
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
              "assets/images/zapato.jpg",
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
