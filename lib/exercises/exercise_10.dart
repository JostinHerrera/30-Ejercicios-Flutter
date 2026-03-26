import 'package:flutter/material.dart';

class Exercise10 extends StatefulWidget {
  const Exercise10({super.key});

  @override
  State<Exercise10> createState() => _Exercise10State();
}

class _Exercise10State extends State<Exercise10> {
  final TextEditingController numeroController = TextEditingController();

  String resultado = "";

  void calcularSumaDigitos() {
    int numero = int.tryParse(numeroController.text) ?? 0;

    if (numero < 0) {
      resultado = "Error: el número debe ser positivo";
      setState(() {});
      return;
    }

    int suma = 0;
    int temp = numero;

    while (temp > 0) {
      int digito = temp % 10;
      suma += digito;
      temp = temp ~/ 10;
    }

    resultado = "La suma de los dígitos de $numero es: $suma";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 10 - Suma de dígitos'),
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
              'Este programa toma un entero positivo y calcula la suma de sus dígitos.',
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
              onPressed: calcularSumaDigitos,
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
