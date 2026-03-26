import 'package:flutter/material.dart';

class Exercise17 extends StatefulWidget {
  const Exercise17({super.key});

  @override
  State<Exercise17> createState() => _Exercise17State();
}

class _Exercise17State extends State<Exercise17> {
  final c1Controller = TextEditingController();
  final c2Controller = TextEditingController();
  final c3Controller = TextEditingController();
  final c4Controller = TextEditingController();
  final c5Controller = TextEditingController();

  String resultado = "";

  void verificarClaves() {
    if (c1Controller.text == "Fiesta" &&
        c2Controller.text == "de" &&
        c3Controller.text == "Jostin" &&
        c4Controller.text == "Herrera" &&
        c5Controller.text == "Brea") {
      resultado = "Bienvenido a la fiesta";
    } else {
      resultado = "Te equivocaste de fiesta";
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 17 - Claves'),
        centerTitle: true,
      ),
      body: Stack(
        children: [
          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Ingrese las 5 claves',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),
                const SizedBox(height: 10),
                const Text(
                  'Este programa pide 5 palabras clave y verifica si coinciden con la clave correcta.',
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: c1Controller,
                  decoration: const InputDecoration(labelText: 'Clave 1'),
                ),
                TextField(
                  controller: c2Controller,
                  decoration: const InputDecoration(labelText: 'Clave 2'),
                ),
                TextField(
                  controller: c3Controller,
                  decoration: const InputDecoration(labelText: 'Clave 3'),
                ),
                TextField(
                  controller: c4Controller,
                  decoration: const InputDecoration(labelText: 'Clave 4'),
                ),
                TextField(
                  controller: c5Controller,
                  decoration: const InputDecoration(labelText: 'Clave 5'),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: verificarClaves,
                  child: const Text('Verificar'),
                ),

                const SizedBox(height: 20),

                Text(
                  resultado,
                  style: const TextStyle(fontSize: 18),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),

          // 🔥 Claves en la esquina
          Positioned(
            top: 10,
            right: 10,
            child: Container(
              padding: const EdgeInsets.all(10),
              color: Colors.black.withOpacity(0.7),
              child: const Text(
                "Claves:\n1. Fiesta\n2. de\n3. Jostin\n4. Herrera\n5. Brea",
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
