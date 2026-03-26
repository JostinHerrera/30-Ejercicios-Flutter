import 'package:flutter/material.dart';
import 'dart:math';

class Exercise26 extends StatefulWidget {
  const Exercise26({super.key});

  @override
  State<Exercise26> createState() => _Exercise26State();
}

class _Exercise26State extends State<Exercise26> {
  final TextEditingController radioController = TextEditingController();

  String resultado = "";

  void calcular() {
    double r = double.tryParse(radioController.text) ?? 0;

    if (r <= 0) {
      resultado = "Error: el radio debe ser mayor que 0";
      setState(() {});
      return;
    }

    double longitud = 2 * pi * r;
    double area = pi * pow(r, 2);
    double volumen = (4 / 3) * pi * pow(r, 3);

    resultado =
        """
Longitud de la circunferencia: ${longitud.toStringAsFixed(2)}
Área del círculo: ${area.toStringAsFixed(2)}
Volumen de la esfera: ${volumen.toStringAsFixed(2)}
""";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 26 - Círculo y esfera'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese el radio',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula la circunferencia, área y volumen de una esfera según el radio dado.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: radioController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Radio',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(onPressed: calcular, child: const Text('Calcular')),

            const SizedBox(height: 20),

            Text(resultado, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
