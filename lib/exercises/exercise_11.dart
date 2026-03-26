import 'package:flutter/material.dart';

class Exercise11 extends StatefulWidget {
  const Exercise11({super.key});

  @override
  State<Exercise11> createState() => _Exercise11State();
}

class _Exercise11State extends State<Exercise11> {
  final TextEditingController precioController = TextEditingController();
  final TextEditingController cantidadController = TextEditingController();

  String resultado = "";

  void calcularFactura() {
    double precio = double.tryParse(precioController.text) ?? 0;
    int cantidad = int.tryParse(cantidadController.text) ?? 0;

    if (precio <= 0 || cantidad <= 0) {
      resultado = "Error: datos inválidos";
      setState(() {});
      return;
    }

    double subtotal = precio * cantidad;
    double iva = subtotal * 0.15;
    double bruto = subtotal + iva;

    double descuento = 0;

    if (bruto > 50) {
      descuento = bruto * 0.05;
    }

    double total = bruto - descuento;

    resultado =
        """
Subtotal: \$${subtotal.toStringAsFixed(2)}
IVA (15%): \$${iva.toStringAsFixed(2)}
Total bruto: \$${bruto.toStringAsFixed(2)}
Descuento: \$${descuento.toStringAsFixed(2)}
Total a pagar: \$${total.toStringAsFixed(2)}
""";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 11 - Factura'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Datos de la compra',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula el monto total de factura con IVA y descuentos.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: precioController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Precio unitario',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: cantidadController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Cantidad',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularFactura,
              child: const Text('Calcular factura'),
            ),

            const SizedBox(height: 20),

            Text(resultado, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
