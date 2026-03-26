import 'package:flutter/material.dart';

class Exercise6 extends StatefulWidget {
  const Exercise6({super.key});

  @override
  State<Exercise6> createState() => _Exercise6State();
}

class _Exercise6State extends State<Exercise6> {
  final TextEditingController nController = TextEditingController();

  String resultado = "";

  void calcularSuma() {
    int n = int.tryParse(nController.text) ?? 0;

    if (n <= 0) {
      resultado = "Error: N debe ser mayor que 0";
    } else {
      int suma = 0;

      for (int i = 1; i <= n; i++) {
        suma += i;
      }

      resultado = "La suma de los primeros $n números es: $suma";
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 6 - Suma de N números'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ingrese el valor de N',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula la suma de los primeros N números enteros positivos.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: nController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'N',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularSuma,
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
