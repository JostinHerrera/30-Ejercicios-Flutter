import 'package:flutter/material.dart';

class Exercise29 extends StatefulWidget {
  const Exercise29({super.key});

  @override
  State<Exercise29> createState() => _Exercise29State();
}

class _Exercise29State extends State<Exercise29> {
  final TextEditingController egresoController = TextEditingController();

  double caja = 500.00;
  double totalEgresos = 0;
  bool terminado = false;

  String resultado = "";

  void agregarEgreso() {
    if (terminado) {
      resultado = "El programa ya terminó. Reinicia para continuar.";
      setState(() {});
      return;
    }

    double egreso = double.tryParse(egresoController.text) ?? 0;

    if (egreso == -1) {
      resultado =
          """
Programa finalizado

Total egresos: \$${totalEgresos.toStringAsFixed(2)}
Dinero restante en caja: \$${caja.toStringAsFixed(2)}
""";
      terminado = true;
      setState(() {});
      return;
    }

    if (egreso < 0) {
      resultado = "Error: egreso inválido";
      setState(() {});
      return;
    }

    if (egreso > caja) {
      resultado = "Error: no hay suficiente dinero en caja";
      setState(() {});
      return;
    }

    totalEgresos += egreso;
    caja -= egreso;

    resultado =
        """
Egreso registrado: \$${egreso.toStringAsFixed(2)}

Total egresos: \$${totalEgresos.toStringAsFixed(2)}
Dinero restante: \$${caja.toStringAsFixed(2)}
""";

    egresoController.clear();
    setState(() {});
  }

  void reiniciar() {
    caja = 3.71;
    totalEgresos = 0;
    terminado = false;
    resultado = "Sistema reiniciado";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 29 - Caja'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            Text(
              'Saldo disponible: \$${caja.toStringAsFixed(2)}',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            const Text(
              'Ingrese egresos (-1 para finalizar)',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa sigue egresos y muestra el total y el dinero restante en caja.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: egresoController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Egreso',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: agregarEgreso,
              child: const Text('Registrar egreso'),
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
