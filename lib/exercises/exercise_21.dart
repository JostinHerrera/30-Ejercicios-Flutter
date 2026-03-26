import 'package:flutter/material.dart';

class Exercise21 extends StatefulWidget {
  const Exercise21({super.key});

  @override
  State<Exercise21> createState() => _Exercise21State();
}

class _Exercise21State extends State<Exercise21> {
  final TextEditingController num1Controller = TextEditingController();
  final TextEditingController num2Controller = TextEditingController();

  int contador = 0;
  String resultado = "";

  void calcular() {
    if (contador >= 10) {
      resultado = "Se alcanzó el límite de 10 operaciones";
      setState(() {});
      return;
    }

    double num1 = double.tryParse(num1Controller.text) ?? 0;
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

    contador++;

    resultado =
        """
Proceso #$contador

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
    contador = 0;
    resultado = "Contador reiniciado";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 21 - Operaciones'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese dos números',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa realiza operaciones básicas (suma, resta, mult, div) hasta 10 veces.',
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
              child: const Text('Reiniciar contador'),
            ),

            const SizedBox(height: 20),

            Text(resultado, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
