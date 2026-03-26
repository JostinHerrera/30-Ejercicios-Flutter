import 'package:flutter/material.dart';

class Exercise18 extends StatefulWidget {
  const Exercise18({super.key});

  @override
  State<Exercise18> createState() => _Exercise18State();
}

class _Exercise18State extends State<Exercise18> {
  final TextEditingController textoController = TextEditingController();

  String resultado = "";

  bool esVocal(String c) {
    return "aeiouAEIOU".contains(c);
  }

  void buscarVocal() {
    String texto = textoController.text;

    for (int i = 0; i < texto.length; i++) {
      if (esVocal(texto[i])) {
        resultado = "Primera vocal encontrada: ${texto[i]}";
        setState(() {});
        return;
      }
    }

    resultado = "No se encontró ninguna vocal";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 18 - Primera vocal'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Ingrese texto o caracteres',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa busca la primera vocal dentro del texto ingresado.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            TextField(
              controller: textoController,
              decoration: const InputDecoration(
                labelText: 'Texto',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: buscarVocal,
              child: const Text('Buscar vocal'),
            ),

            const SizedBox(height: 20),

            Text(resultado, style: const TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
