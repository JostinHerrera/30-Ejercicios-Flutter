import 'package:flutter/material.dart';
import 'dart:math';

class Exercise20 extends StatefulWidget {
  const Exercise20({super.key});

  @override
  State<Exercise20> createState() => _Exercise20State();
}

class _Exercise20State extends State<Exercise20> {
  final TextEditingController aController = TextEditingController();
  final TextEditingController bController = TextEditingController();
  final TextEditingController cController = TextEditingController();

  String resultado = "";

  void calcular() {
    double a = double.tryParse(aController.text) ?? 0;
    double b = double.tryParse(bController.text) ?? 0;
    double c = double.tryParse(cController.text) ?? 0;

    if (a == 0) {
      resultado = "Error: 'a' no puede ser 0";
      setState(() {});
      return;
    }

    double discriminante = (b * b) - (4 * a * c);

    if (discriminante > 0) {
      double x1 = (-b + sqrt(discriminante)) / (2 * a);
      double x2 = (-b - sqrt(discriminante)) / (2 * a);

      resultado =
          "Dos soluciones reales:\nx1 = ${x1.toStringAsFixed(2)}\nx2 = ${x2.toStringAsFixed(2)}";
    } else if (discriminante == 0) {
      double x = -b / (2 * a);

      resultado = "Una solución real:\nx = ${x.toStringAsFixed(2)}";
    } else {
      double real = -b / (2 * a);
      double imaginaria = sqrt(-discriminante) / (2 * a);

      resultado =
          """
Soluciones imaginarias:
x1 = ${real.toStringAsFixed(2)} + ${imaginaria.toStringAsFixed(2)}i
x2 = ${real.toStringAsFixed(2)} - ${imaginaria.toStringAsFixed(2)}i
""";
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 20 - Ecuación Cuadrática'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese los coeficientes',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa resuelve la ecuación cuadrática y muestra las raíces según X.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: aController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'a',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: bController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'b',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: cController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'c',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(onPressed: calcular, child: const Text('Calcular')),

            const SizedBox(height: 20),

            Text(
              resultado,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
