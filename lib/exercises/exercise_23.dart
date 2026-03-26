import 'package:flutter/material.dart';

class Exercise23 extends StatefulWidget {
  const Exercise23({super.key});

  @override
  State<Exercise23> createState() => _Exercise23State();
}

class _Exercise23State extends State<Exercise23> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  String resultado = "";
  bool terminado = false;

  void calcular() {
    if (terminado) {
      resultado = "El proceso ya terminó. Reinicia para continuar.";
      setState(() {});
      return;
    }

    double num1 = double.tryParse(num1Controller.text) ?? 0;

    if (num1 == 0) {
      resultado = "Programa finalizado";
      terminado = true;
      setState(() {});
      return;
    }

    double num2 = double.tryParse(num2Controller.text) ?? 0;

    double suma = num1 + num2;
    double resta = num1 - num2;
    double multiplicacion = num1 * num2;

    String division;

    if (num2 != 0) {
      division = (num1 / num2).toStringAsFixed(2);
    } else {
      division = "No se puede dividir entre 0";
    }

    resultado =
        """
Suma: ${suma.toStringAsFixed(2)}
Resta: ${resta.toStringAsFixed(2)}
Multiplicación: ${multiplicacion.toStringAsFixed(2)}
División: $division
""";

    num1Controller.clear();
    num2Controller.clear();

    setState(() {});
  }

  void reiniciar() {
    terminado = false;
    resultado = "Proceso reiniciado";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 23 - Operaciones'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese dos números (0 en el primero para salir)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa procesa pares de números (0 detiene) y muestra operaciones básicas.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número 1',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: num2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número 2',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(onPressed: calcular, child: const Text('Calcular')),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: reiniciar,
              child: const Text('Reiniciar'),
            ),

            const SizedBox(height: 20),

            Text(resultado, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
