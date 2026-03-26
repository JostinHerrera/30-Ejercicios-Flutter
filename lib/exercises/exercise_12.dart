import 'package:flutter/material.dart';

class Exercise12 extends StatefulWidget {
  const Exercise12({super.key});

  @override
  State<Exercise12> createState() => _Exercise12State();
}

class _Exercise12State extends State<Exercise12> {
  final TextEditingController numeroController = TextEditingController();

  int pares = 0;
  int impares = 0;
  int positivos = 0;
  int negativos = 0;
  int contador = 0;

  String resultado = "";

  void agregarNumero() {
    int numero = int.tryParse(numeroController.text) ?? 0;

    if (contador >= 50) {
      resultado = "Ya ingresaste los 50 números";
      setState(() {});
      return;
    }

    contador++;

    // Par o impar
    if (numero % 2 == 0) {
      pares++;
    } else {
      impares++;
    }

    // Positivo o negativo
    if (numero > 0) {
      positivos++;
    } else if (numero < 0) {
      negativos++;
    }

    resultado =
        """
Cantidad ingresada: $contador / 50

Pares: $pares
Impares: $impares
Positivos: $positivos
Negativos: $negativos
""";

    numeroController.clear();
    setState(() {});
  }

  void reiniciar() {
    pares = 0;
    impares = 0;
    positivos = 0;
    negativos = 0;
    contador = 0;
    resultado = "Datos reiniciados";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 12 - Contadores'),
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
              'Este programa evalúa hasta 50 números y cuenta pares, impares, positivos y negativos.',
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
              onPressed: agregarNumero,
              child: const Text('Agregar número'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: reiniciar,
              child: const Text('Reiniciar'),
            ),

            const SizedBox(height: 20),

            Text(
              resultado,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.left,
            ),
          ],
        ),
      ),
    );
  }
}
