import 'package:flutter/material.dart';

class Exercise27 extends StatefulWidget {
  const Exercise27({super.key});

  @override
  State<Exercise27> createState() => _Exercise27State();
}

class _Exercise27State extends State<Exercise27> {
  final TextEditingController consumoController = TextEditingController();

  int contador = 0;
  double totalPagos = 0;

  String resultado = "";

  void agregarConsumo() {
    if (contador >= 130) {
      resultado = "Ya se registraron los 130 consumos";
      setState(() {});
      return;
    }

    double consumo = double.tryParse(consumoController.text) ?? 0;

    if (consumo <= 0) {
      resultado = "Error: consumo inválido";
      setState(() {});
      return;
    }

    double descuento = 0;

    if (consumo > 130) {
      descuento = consumo * 0.15;
    }

    double pago = consumo - descuento;

    totalPagos += pago;
    contador++;

    resultado =
        """
Consumo #$contador
Consumo: \$${consumo.toStringAsFixed(2)}
Descuento: \$${descuento.toStringAsFixed(2)}
Pago: \$${pago.toStringAsFixed(2)}

Total acumulado: \$${totalPagos.toStringAsFixed(2)}
""";

    consumoController.clear();
    setState(() {});
  }

  void reiniciar() {
    contador = 0;
    totalPagos = 0;
    resultado = "Datos reiniciados";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 27 - Restaurante'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese consumo',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula pagos y descuentos para consumos en un restaurante hasta 130 registros.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: consumoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Consumo',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: agregarConsumo,
              child: const Text('Agregar consumo'),
            ),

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
