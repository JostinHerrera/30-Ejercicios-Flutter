import 'package:flutter/material.dart';

class Exercise28 extends StatefulWidget {
  const Exercise28({super.key});

  @override
  State<Exercise28> createState() => _Exercise28State();
}

class _Exercise28State extends State<Exercise28> {
  final TextEditingController numeroController = TextEditingController();

  String resultado = "";

  void calcularSuma() {
    int n = int.tryParse(numeroController.text) ?? 0;

    if (n < 8) {
      resultado = "Error: el número debe ser mayor o igual a 8";
      setState(() {});
      return;
    }

    int suma = 0;

    for (int i = 8; i <= n; i++) {
      suma += i;
    }

    resultado = "La suma desde 8 hasta $n es: $suma";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 28 - Suma desde 8'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese un número (>= 8)',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa suma los números desde 8 hasta el número ingresado.',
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
              onPressed: calcularSuma,
              child: const Text('Calcular'),
            ),

            const SizedBox(height: 20),

            Text(resultado, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
