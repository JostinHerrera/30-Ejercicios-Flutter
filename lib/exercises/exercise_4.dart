import 'package:flutter/material.dart';

class Exercise4 extends StatefulWidget {
  const Exercise4({super.key});

  @override
  State<Exercise4> createState() => _Exercise4State();
}

class _Exercise4State extends State<Exercise4> {
  final TextEditingController tiempoController = TextEditingController();

  String resultado = "";

  void calcularTiempo() {
    int segundos = int.tryParse(tiempoController.text) ?? 0;

    if (segundos < 0) {
      resultado = "Error: el tiempo no puede ser negativo";
    } else {
      int minutos = segundos ~/ 60;
      int restantes = segundos % 60;

      resultado = "$segundos segundos = $minutos minutos y $restantes segundos";
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 4 - Tiempo'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ingrese el tiempo en segundos',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Este programa convierte segundos a minutos y segundos restantes.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: tiempoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Segundos',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularTiempo,
              child: const Text('Calcular'),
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
    );
  }
}
