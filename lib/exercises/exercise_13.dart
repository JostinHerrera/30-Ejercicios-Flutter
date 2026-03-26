import 'package:flutter/material.dart';

class Exercise13 extends StatefulWidget {
  const Exercise13({super.key});

  @override
  State<Exercise13> createState() => _Exercise13State();
}

class _Exercise13State extends State<Exercise13> {
  final TextEditingController numeroController = TextEditingController();

  String resultado = "";

  void calcularFactorial() {
    int n = int.tryParse(numeroController.text) ?? -1;

    if (n < 0) {
      resultado = "Error: el número debe ser mayor o igual a 0";
      setState(() {});
      return;
    }

    int factorial = 1;

    for (int i = 1; i <= n; i++) {
      factorial *= i;
    }

    resultado = "El factorial de $n es: $factorial";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 13 - Factorial'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese un número',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula el factorial del número ingresado.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: numeroController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularFactorial,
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
