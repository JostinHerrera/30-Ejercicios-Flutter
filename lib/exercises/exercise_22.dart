import 'package:flutter/material.dart';
import 'dart:math';

class Exercise22 extends StatefulWidget {
  const Exercise22({super.key});

  @override
  State<Exercise22> createState() => _Exercise22State();
}

class _Exercise22State extends State<Exercise22> {
  final TextEditingController numeroController = TextEditingController();

  String resultado = "";
  bool terminado = false;

  void calcular() {
    if (terminado) {
      resultado = "El proceso ya terminó. Reinicia para continuar.";
      setState(() {});
      return;
    }

    double numero = double.tryParse(numeroController.text) ?? 0;

    if (numero == 0) {
      resultado = "Programa finalizado (ingresaste 0)";
      terminado = true;
      setState(() {});
      return;
    }

    double cubo = numero * numero * numero;
    String raiz;

    if (numero >= 0) {
      raiz = sqrt(numero).toStringAsFixed(2);
    } else {
      raiz = "No tiene raíz real";
    }

    resultado =
        """
Número: $numero
Cubo: ${cubo.toStringAsFixed(2)}
Raíz cuadrada: $raiz
""";

    numeroController.clear();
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
        title: const Text('Ejercicio 22 - Cubo y raíz'),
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
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula el cubo y raíz del número ingresado',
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
