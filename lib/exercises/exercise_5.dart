import 'package:flutter/material.dart';

class Exercise5 extends StatefulWidget {
  const Exercise5({super.key});

  @override
  State<Exercise5> createState() => _Exercise5State();
}

class _Exercise5State extends State<Exercise5> {
  final TextEditingController minutosController = TextEditingController();

  String resultado = "";

  void calcularTiempo() {
    int minutos = int.tryParse(minutosController.text) ?? 0;

    if (minutos < 0) {
      resultado = "Error: el tiempo no puede ser negativo";
    } else {
      int dias = minutos ~/ 1440;
      int resto = minutos % 1440;
      int horas = resto ~/ 60;
      int minutosRestantes = resto % 60;

      resultado =
          "$minutos minutos = $dias días, $horas horas y $minutosRestantes minutos";
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 5 - Tiempo'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ingrese el tiempo en minutos',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Este programa convierte minutos a días, horas y minutos restantes.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: minutosController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Minutos',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularTiempo,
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
