import 'package:flutter/material.dart';

class Exercise19 extends StatefulWidget {
  const Exercise19({super.key});

  @override
  State<Exercise19> createState() => _Exercise19State();
}

class _Exercise19State extends State<Exercise19> {
  final TextEditingController numeroController = TextEditingController();

  String resultado = "";

  void verificarNumero() {
    double numero = double.tryParse(numeroController.text) ?? 0;

    if (numero == numero.truncateToDouble()) {
      resultado = "El número no tiene parte fraccionaria";
    } else {
      resultado = "El número tiene parte fraccionaria";
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 19 - Parte fraccionaria'),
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

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa indica si un número tiene parte fraccionaria o es entero.',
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
              onPressed: verificarNumero,
              child: const Text('Verificar'),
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
