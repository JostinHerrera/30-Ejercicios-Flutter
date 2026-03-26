import 'package:flutter/material.dart';

class Exercise8 extends StatefulWidget {
  const Exercise8({super.key});

  @override
  State<Exercise8> createState() => _Exercise8State();
}

class _Exercise8State extends State<Exercise8> {
  final TextEditingController horasController = TextEditingController();
  final TextEditingController tarifaController = TextEditingController();

  String resultado = "";

  void calcularSalario() {
    double horas = double.tryParse(horasController.text) ?? 0;
    double tarifa = double.tryParse(tarifaController.text) ?? 0;

    if (horas < 0 || tarifa < 0) {
      resultado = "Error: valores inválidos";
    } else {
      double salario = horas * tarifa;
      resultado = "El salario es: \$${salario.toStringAsFixed(2)}";
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 8 - Salario'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ingrese los datos',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula el salario según horas y tarifa, con cálculo directo sin horas extras.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: horasController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Horas trabajadas',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: tarifaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tarifa por hora',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularSalario,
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
