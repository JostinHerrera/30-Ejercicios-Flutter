import 'package:flutter/material.dart';

class Exercise7 extends StatefulWidget {
  const Exercise7({super.key});

  @override
  State<Exercise7> createState() => _Exercise7State();
}

class _Exercise7State extends State<Exercise7> {
  final TextEditingController horasController = TextEditingController();
  final TextEditingController tarifaController = TextEditingController();

  double totalSalarios = 0;
  String resultado = "";

  void agregarSalario() {
    double horas = double.tryParse(horasController.text) ?? 0;
    double tarifa = double.tryParse(tarifaController.text) ?? 0;

    double salario = 0;

    if (horas >= 0 && horas <= 40) {
      salario = horas * tarifa;
    } else if (horas > 40) {
      double horasextra = horas - 40;
      double tarifaextra = tarifa + (0.5 * tarifa);
      salario = (horasextra * tarifaextra) + (40 * tarifa);
    } else {
      resultado = "Error: horas inválidas";
      setState(() {});
      return;
    }

    totalSalarios += salario;

    resultado =
        "Salario agregado: \$${salario.toStringAsFixed(2)}\nTotal acumulado: \$${totalSalarios.toStringAsFixed(2)}";

    horasController.clear();
    tarifaController.clear();

    setState(() {});
  }

  void reiniciar() {
    totalSalarios = 0;
    resultado = "Total reiniciado";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 7 - Total de salarios'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Ingrese datos del trabajador',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Este programa calcula el acumulado de salarios con horas extras: 50% adicional para horas >40.',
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
                labelText: 'Tarifa',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: agregarSalario,
              child: const Text('Agregar salario'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: reiniciar,
              child: const Text('Reiniciar total'),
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
