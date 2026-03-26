import 'package:flutter/material.dart';

class Exercise1 extends StatefulWidget {
  const Exercise1({super.key});

  @override
  State<Exercise1> createState() => _Exercise1State();
}

class _Exercise1State extends State<Exercise1> {
  final TextEditingController horasController = TextEditingController();
  final TextEditingController tarifaController = TextEditingController();

  String resultado = "";

  void calcularSalario() {
    double horastrabajadas = double.tryParse(horasController.text) ?? 0;
    double tarifa = double.tryParse(tarifaController.text) ?? 0;

    double salario = 0;

    if (horastrabajadas >= 0 && horastrabajadas <= 40) {
      salario = horastrabajadas * tarifa;
      resultado = "El salario es: \$${salario.toStringAsFixed(2)}";
    } else if (horastrabajadas > 40) {
      double horasextra = horastrabajadas - 40;
      double tarifaextra = tarifa + (0.5 * tarifa);

      salario = (horasextra * tarifaextra) + (40 * tarifa);
      resultado = "El salario es: \$${salario.toStringAsFixed(2)}";
    } else {
      resultado = "Las horas trabajadas no pueden ser negativas";
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cálculo de Salario'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese los datos',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula el salario neto con horas extra. '
              'El usuario ingresa horas trabajadas y tarifa por hora, '
              'y obtiene el total considerando 40h normales y +50% extra.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: horasController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Horas trabajadas',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: tarifaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Tarifa por hora',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: calcularSalario,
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
