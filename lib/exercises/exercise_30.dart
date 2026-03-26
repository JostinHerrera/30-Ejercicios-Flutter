import 'package:flutter/material.dart';

class Exercise30 extends StatefulWidget {
  const Exercise30({super.key});

  @override
  State<Exercise30> createState() => _Exercise30State();
}

class _Exercise30State extends State<Exercise30> {
  final TextEditingController nota1Controller = TextEditingController();
  final TextEditingController nota2Controller = TextEditingController();

  String resultado = "";

  void calcularPromedio() {
    double nota1 = double.tryParse(nota1Controller.text) ?? -1;
    double nota2 = double.tryParse(nota2Controller.text) ?? -1;

    if (nota1 < 0 || nota2 < 0) {
      resultado = "Error: las notas deben ser válidas";
      setState(() {});
      return;
    }

    double promedio = (nota1 + nota2) / 2;

    String estado = promedio >= 70 ? "Aprobado" : "Desaprobado";

    resultado =
        """
Promedio: ${promedio.toStringAsFixed(2)}
Resultado: $estado
""";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 30 - Promedio'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese dos notas',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula el promedio de dos notas y muestra aprobado o desaprobado.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: nota1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Nota 1',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: nota2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Nota 2',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularPromedio,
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
