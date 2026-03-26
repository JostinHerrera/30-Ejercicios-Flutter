import 'package:flutter/material.dart';

class Exercise15 extends StatefulWidget {
  const Exercise15({super.key});

  @override
  State<Exercise15> createState() => _Exercise15State();
}

class _Exercise15State extends State<Exercise15> {
  final TextEditingController inicioController = TextEditingController();
  final TextEditingController finController = TextEditingController();

  String resultado = "";

  void calcular() {
    int inicio = int.tryParse(inicioController.text) ?? 0;
    int fin = int.tryParse(finController.text) ?? 0;

    if (inicio >= fin || inicio < 0 || fin < 0) {
      resultado =
          "Error: ingrese números válidos (inicio < fin, ambos positivos)";
      setState(() {});
      return;
    }

    int contador = 0;

    for (int i = inicio; i <= fin; i++) {
      if (i % 2 == 0) {
        contador++;
      }
    }

    resultado = "Cantidad de números pares entre $inicio y $fin: $contador";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 15 - Contar Pares'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              const Text(
                'Ingrese el rango para contar pares',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 10),
              const Text(
                'Este programa cuenta los números pares entre dos números que ingrese.',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: inicioController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Número inicial',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: finController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Número final',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: calcular,
                child: const Text('Calcular'),
              ),

              const SizedBox(height: 20),

              Text(
                resultado,
                style: const TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
