import 'package:flutter/material.dart';

class Exercise14 extends StatefulWidget {
  const Exercise14({super.key});

  @override
  State<Exercise14> createState() => _Exercise14State();
}

class _Exercise14State extends State<Exercise14> {
  final TextEditingController aController = TextEditingController();
  final TextEditingController bController = TextEditingController();

  String resultado = "";

  void calcularMedia() {
    double a = double.tryParse(aController.text) ?? 0;
    double b = double.tryParse(bController.text) ?? 0;

    double d = b - a;
    double suma = 0;
    double actual = a;

    String lista = "";

    for (int i = 1; i <= 100; i++) {
      suma += actual;
      lista += "${actual.toStringAsFixed(0)}, ";
      actual += d;
    }

    double media = suma / 100;

    resultado =
        """
Primeros números:
${lista.substring(0, lista.length > 100 ? 100 : lista.length)}...

Media: ${media.toStringAsFixed(2)}
""";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 14 - Media'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese los dos primeros números',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula una progresión de 100 términos y su media.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: aController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Primer número',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: bController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Segundo número',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularMedia,
              child: const Text('Calcular media'),
            ),

            const SizedBox(height: 20),

            Text(resultado, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
