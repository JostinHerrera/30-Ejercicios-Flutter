import 'package:flutter/material.dart';

class Exercise3 extends StatefulWidget {
  const Exercise3({super.key});

  @override
  State<Exercise3> createState() => _Exercise3State();
}

class _Exercise3State extends State<Exercise3> {
  final TextEditingController montoController = TextEditingController();

  String resultado = "";

  void calcularDescuento() {
    double monto = double.tryParse(montoController.text) ?? 0;

    double descuento = 0;
    double porcentaje = 0;

    if (monto > 100) {
      porcentaje = 0.10;
      descuento = monto * porcentaje;
    } else if (monto > 0 && monto <= 100) {
      porcentaje = 0.02;
      descuento = monto * porcentaje;
    } else {
      resultado = "Error: el monto no puede ser negativo o cero";
      setState(() {});
      return;
    }

    double total = monto - descuento;

    resultado =
        """
Monto original: \$${monto.toStringAsFixed(2)}
Porcentaje aplicado: ${(porcentaje * 100).toStringAsFixed(0)}%
Descuento: \$${descuento.toStringAsFixed(2)}
Total a pagar: \$${total.toStringAsFixed(2)}
""";

    setState(() {});
  }

  void limpiar() {
    montoController.clear();
    resultado = "";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 3 - Descuento'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ingrese el monto',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const Text(
              '10% si es mayor a 100\n2% si está entre 0 y 100',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            TextField(
              controller: montoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Monto',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularDescuento,
              child: const Text('Calcular'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(onPressed: limpiar, child: const Text('Limpiar')),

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
