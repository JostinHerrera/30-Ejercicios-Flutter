import 'package:flutter/material.dart';

class Exercise16 extends StatefulWidget {
  const Exercise16({super.key});

  @override
  State<Exercise16> createState() => _Exercise16State();
}

class _Exercise16State extends State<Exercise16> {
  int ajedrez = 0;
  int futbol = 0;
  int voley = 0;
  int basquet = 0;

  int contador = 0;

  String resultado = "";

  void registrar(String deporte) {
    if (contador >= 400) {
      resultado =
          """
Se registraron las 400 personas

Ajedrez: $ajedrez
Fútbol: $futbol
Vóley: $voley
Básquet: $basquet
""";
      setState(() {});
      return;
    }

    switch (deporte) {
      case "ajedrez":
        ajedrez++;
        break;
      case "futbol":
        futbol++;
        break;
      case "voley":
        voley++;
        break;
      case "basquet":
        basquet++;
        break;
    }

    contador++;

    resultado =
        """
Persona #$contador registrada

Ajedrez: $ajedrez
Fútbol: $futbol
Vóley: $voley
Básquet: $basquet
""";

    setState(() {});
  }

  void reiniciar() {
    ajedrez = 0;
    futbol = 0;
    voley = 0;
    basquet = 0;
    contador = 0;
    resultado = "Datos reiniciados";
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 16 - Deportes'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            const Text(
              'Seleccione el deporte',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),
            const SizedBox(height: 10),
            const Text(
              'Este programa registra personas en cada deporte y muestra el conteo acumulado.',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => registrar("ajedrez"),
                  child: const Text('Ajedrez'),
                ),
                ElevatedButton(
                  onPressed: () => registrar("futbol"),
                  child: const Text('Fútbol'),
                ),
                ElevatedButton(
                  onPressed: () => registrar("voley"),
                  child: const Text('Vóley'),
                ),
                ElevatedButton(
                  onPressed: () => registrar("basquet"),
                  child: const Text('Básquet'),
                ),
              ],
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
