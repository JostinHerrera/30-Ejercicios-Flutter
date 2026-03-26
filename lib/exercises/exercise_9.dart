import 'package:flutter/material.dart';

class Exercise9 extends StatefulWidget {
  const Exercise9({super.key});

  @override
  State<Exercise9> createState() => _Exercise9State();
}

class _Exercise9State extends State<Exercise9> {
  final TextEditingController notaController = TextEditingController();

  int aprobadas = 0;
  int desaprobadas = 0;

  double sumaTotal = 0;
  double sumaAprobadas = 0;
  double sumaDesaprobadas = 0;

  int totalNotas = 0;

  String resultado = "";

  void agregarNota() {
    double nota = double.tryParse(notaController.text) ?? -1;

    if (nota < 0 || nota > 100) {
      resultado = "Error: nota inválida (0 - 100)";
      setState(() {});
      return;
    }

    totalNotas++;
    sumaTotal += nota;

    if (nota >= 70) {
      aprobadas++;
      sumaAprobadas += nota;
    } else {
      desaprobadas++;
      sumaDesaprobadas += nota;
    }

    double promedio = sumaTotal / totalNotas;
    double promedioAprobadas = aprobadas > 0 ? sumaAprobadas / aprobadas : 0;
    double promedioDesaprobadas = desaprobadas > 0
        ? sumaDesaprobadas / desaprobadas
        : 0;

    resultado =
        """
Total notas: $totalNotas
Aprobadas: $aprobadas
Desaprobadas: $desaprobadas

Promedio general: ${promedio.toStringAsFixed(2)}
Promedio aprobadas: ${promedioAprobadas.toStringAsFixed(2)}
Promedio desaprobadas: ${promedioDesaprobadas.toStringAsFixed(2)}
""";

    notaController.clear();
    setState(() {});
  }

  void reiniciar() {
    aprobadas = 0;
    desaprobadas = 0;
    sumaTotal = 0;
    sumaAprobadas = 0;
    sumaDesaprobadas = 0;
    totalNotas = 0;
    resultado = "Datos reiniciados";

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 9 - Notas'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese una nota',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa permite agregar notas (0-100) y calcula estadísticas como promedio, mayor, menor, etc.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: notaController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Nota (0 - 100)',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: agregarNota,
              child: const Text('Agregar nota'),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: reiniciar,
              child: const Text('Reiniciar'),
            ),

            const SizedBox(height: 20),

            Text(
              resultado,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.left,
            ),
          ],
        ),
      ),
    );
  }
}
