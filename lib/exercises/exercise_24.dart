import 'package:flutter/material.dart';
import 'dart:math';

class Exercise24 extends StatefulWidget {
  const Exercise24({super.key});

  @override
  State<Exercise24> createState() => _Exercise24State();
}

class _Exercise24State extends State<Exercise24> {
  final TextEditingController aController = TextEditingController();
  final TextEditingController bController = TextEditingController();
  final TextEditingController cController = TextEditingController();

  String resultado = "";

  void calcularArea() {
    double a = double.tryParse(aController.text) ?? 0;
    double b = double.tryParse(bController.text) ?? 0;
    double c = double.tryParse(cController.text) ?? 0;

    // Validación de lados positivos
    if (a <= 0 || b <= 0 || c <= 0) {
      resultado = "Error: los lados deben ser mayores que 0";
      setState(() {});
      return;
    }

    // Validación de triángulo
    if (a + b <= c || a + c <= b || b + c <= a) {
      resultado = "Error: los valores no forman un triángulo válido";
      setState(() {});
      return;
    }

    double s = (a + b + c) / 2;
    double area = sqrt(s * (s - a) * (s - b) * (s - c));

    resultado = "Área del triángulo: ${area.toStringAsFixed(2)}";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 24 - Área del triángulo'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese los lados del triángulo',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula el área de un triángulo usando la fórmula de Herón.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: aController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Lado a',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: bController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Lado b',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: cController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Lado c',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularArea,
              child: const Text('Calcular área'),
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
