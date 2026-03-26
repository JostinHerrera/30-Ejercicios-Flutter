import 'package:flutter/material.dart';
import 'dart:math';

class Exercise25 extends StatefulWidget {
  const Exercise25({super.key});

  @override
  State<Exercise25> createState() => _Exercise25State();
}

class _Exercise25State extends State<Exercise25> {
  final TextEditingController aController = TextEditingController();
  final TextEditingController bController = TextEditingController();

  String resultado = "";

  void calcularHipotenusa() {
    double a = double.tryParse(aController.text) ?? 0;
    double b = double.tryParse(bController.text) ?? 0;

    if (a <= 0 || b <= 0) {
      resultado = "Error: los catetos deben ser mayores que 0";
      setState(() {});
      return;
    }

    double c = sqrt((a * a) + (b * b));

    resultado = "Hipotenusa: ${c.toStringAsFixed(2)}";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 25 - Pitágoras'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese los catetos',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula la hipotenusa de un triángulo rectángulo con el teorema de Pitágoras.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: aController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Cateto a',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: bController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Cateto b',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularHipotenusa,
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
