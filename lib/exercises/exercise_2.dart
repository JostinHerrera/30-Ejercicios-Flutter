import 'package:flutter/material.dart';

class Exercise2 extends StatefulWidget {
  const Exercise2({super.key});

  @override
  State<Exercise2> createState() => _Exercise2State();
}

class _Exercise2State extends State<Exercise2> {
  final TextEditingController sueldoController = TextEditingController();

  String resultado = "";

  void calcularDescuento() {
    double sueldo = double.tryParse(sueldoController.text) ?? 0;

    double descuento = 0;
    double sueldoneto = 0;

    if (sueldo >= 0 && sueldo <= 1000) {
      descuento = sueldo * 0.10;
    } else if (sueldo <= 2000) {
      descuento = (1000 * 0.10) + ((sueldo - 1000) * 0.05);
    } else if (sueldo > 2000) {
      descuento = (1000 * 0.10) + (1000 * 0.05) + ((sueldo - 2000) * 0.03);
    } else {
      resultado = "Error: el sueldo no puede ser negativo";
      setState(() {});
      return;
    }

    sueldoneto = sueldo - descuento;

    resultado =
        "Descuento: \$${descuento.toStringAsFixed(2)}\nSueldo neto: \$${sueldoneto.toStringAsFixed(2)}";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cálculo de Descuento'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese el sueldo',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            const Text(
              'Este programa calcula el descuento sobre el salario según tramos: 10% para los primeros 1000, 5% para la parte entre 1000 y 2000 y 3% para el resto.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: sueldoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Sueldo',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularDescuento,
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
