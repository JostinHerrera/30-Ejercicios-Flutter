import 'package:flutter/material.dart';
import 'package:ejerciciosflutter/exercises/exercise_1.dart';
import 'package:ejerciciosflutter/exercises/exercise_2.dart';
import 'package:ejerciciosflutter/exercises/exercise_3.dart';
import 'package:ejerciciosflutter/exercises/exercise_4.dart';
import 'package:ejerciciosflutter/exercises/exercise_5.dart';
import 'package:ejerciciosflutter/exercises/exercise_6.dart';
import 'package:ejerciciosflutter/exercises/exercise_7.dart';
import 'package:ejerciciosflutter/exercises/exercise_8.dart';
import 'package:ejerciciosflutter/exercises/exercise_9.dart';
import 'package:ejerciciosflutter/exercises/exercise_10.dart';
import 'package:ejerciciosflutter/exercises/exercise_11.dart';
import 'package:ejerciciosflutter/exercises/exercise_12.dart';
import 'package:ejerciciosflutter/exercises/exercise_13.dart';
import 'package:ejerciciosflutter/exercises/exercise_14.dart';
import 'package:ejerciciosflutter/exercises/exercise_15.dart';
import 'package:ejerciciosflutter/exercises/exercise_16.dart';
import 'package:ejerciciosflutter/exercises/exercise_17.dart';
import 'package:ejerciciosflutter/exercises/exercise_18.dart';
import 'package:ejerciciosflutter/exercises/exercise_19.dart';
import 'package:ejerciciosflutter/exercises/exercise_20.dart';
import 'package:ejerciciosflutter/exercises/exercise_21.dart';
import 'package:ejerciciosflutter/exercises/exercise_22.dart';
import 'package:ejerciciosflutter/exercises/exercise_23.dart';
import 'package:ejerciciosflutter/exercises/exercise_24.dart';
import 'package:ejerciciosflutter/exercises/exercise_25.dart';
import 'package:ejerciciosflutter/exercises/exercise_26.dart';
import 'package:ejerciciosflutter/exercises/exercise_27.dart';
import 'package:ejerciciosflutter/exercises/exercise_28.dart';
import 'package:ejerciciosflutter/exercises/exercise_29.dart';
import 'package:ejerciciosflutter/exercises/exercise_30.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Gestor de Botones',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.blue.shade50,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          centerTitle: true,
          elevation: 4,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      home: const MyHomePage(title: 'Gestor de Botones'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _currentPage = 0;
  final int _totalPages = 3;
  final int _buttonsPerPage = 10;
  bool _isGrid = true;

  final Map<int, String> exerciseNames = {
    1: 'Cálculo de Salario',
    2: 'Cálculo de Descuento',
    3: 'Descuentos en Compras',
    4: 'Tiempo a minutos',
    5: 'Minutos a horas',
    6: 'Suma de N números',
    7: 'Total de salarios',
    8: 'Salario de empleados',
    9: 'Notas aprobadas o desaprobadas',
    10: 'Suma de dígitos',
    11: 'Factura de compra',
    12: 'Contadores de números pares e impares',
    13: 'Factorial de un número',
    14: 'Media de 100 números',
    15: 'Pares entre dos números',
    16: 'Contador de deportes',
    17: 'Invitacion de 5 Claves',
    18: 'Primera vocal en una frase',
    19: 'Parte fraccionaria',
    20: 'Ecuación Cuadrática',
    21: 'Operaciones matemáticas',
    22: 'Cubo y raíz cuadrada',
    23: 'Operaciones con números',
    24: 'Área del triángulo',
    25: 'Teorema de Pitágoras',
    26: 'Area y volumen de círculo y esfera',
    27: 'Factura de restaurante',
    28: 'Suma desde 8',
    29: 'Caja con saldo',
    30: 'Promedio de notas',
  };

  void _toggleView() {
    setState(() {
      _isGrid = !_isGrid;
    });
  }

  void _previousPage() {
    setState(() {
      if (_currentPage > 0) {
        _currentPage--;
      }
    });
  }

  void _nextPage() {
    setState(() {
      if (_currentPage < _totalPages - 1) {
        _currentPage++;
      }
    });
  }

  void _onButtonPressed(int buttonNumber) {
    String exerciseName = exerciseNames[buttonNumber] ?? 'Ejercicio';
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => _getExerciseScreen(buttonNumber, exerciseName),
      ),
    );
  }

  // Función para cargar la pantalla correcta según el número
  Widget _getExerciseScreen(int number, String name) {
    switch (number) {
      case 1:
        return const Exercise1();
      case 2:
        return const Exercise2();
      case 3:
        return const Exercise3();
      case 4:
        return const Exercise4();
      case 5:
        return const Exercise5();
      case 6:
        return const Exercise6();
      case 7:
        return const Exercise7();
      case 8:
        return const Exercise8();
      case 9:
        return const Exercise9();
      case 10:
        return const Exercise10();
      case 11:
        return const Exercise11();
      case 12:
        return const Exercise12();
      case 13:
        return const Exercise13();
      case 14:
        return const Exercise14();
      case 15:
        return const Exercise15();
      case 16:
        return const Exercise16();
      case 17:
        return const Exercise17();
      case 18:
        return const Exercise18();
      case 19:
        return const Exercise19();
      case 20:
        return const Exercise20();
      case 21:
        return const Exercise21();
      case 22:
        return const Exercise22();
      case 23:
        return const Exercise23();
      case 24:
        return const Exercise24();
      case 25:
        return const Exercise25();
      case 26:
        return const Exercise26();
      case 27:
        return const Exercise27();
      case 28:
        return const Exercise28();
      case 29:
        return const Exercise29();
      case 30:
        return const Exercise30();
      default:
        return const Exercise1();
    }
  }

  @override
  Widget build(BuildContext context) {
    int startIndex = _currentPage * _buttonsPerPage;
    int endIndex = startIndex + _buttonsPerPage;
    List<int> currentPageButtons = List.generate(
      30,
      (index) => index + 1,
    ).sublist(startIndex, endIndex);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.primary,
        title: Text(widget.title),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(_isGrid ? Icons.list : Icons.grid_view),
            tooltip: _isGrid ? 'Cambiar a lista' : 'Cambiar a cuadrícula',
            onPressed: _toggleView,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Títulopágina
            Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: Text(
                'Página ${_currentPage + 1} de $_totalPages',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ),
            // Contenido de botones: cuadrícula o lista
            Expanded(
              child: _isGrid
                  ? GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 5,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8,
                            childAspectRatio: 1.0,
                          ),
                      itemCount: currentPageButtons.length,
                      itemBuilder: (context, index) {
                        int buttonNumber = currentPageButtons[index];
                        String buttonName =
                            exerciseNames[buttonNumber] ?? 'Ejercicio';
                        return GestureDetector(
                          onTap: () => _onButtonPressed(buttonNumber),
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [
                                  Theme.of(context).colorScheme.primary,
                                  Theme.of(
                                    context,
                                  ).colorScheme.primary.withOpacity(0.7),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.primary.withOpacity(0.3),
                                  blurRadius: 8,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: () => _onButtonPressed(buttonNumber),
                                borderRadius: BorderRadius.circular(12),
                                child: Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          '$buttonNumber',
                                          style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          buttonName,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color: Colors.white70,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    )
                  : ListView.builder(
                      itemCount: currentPageButtons.length,
                      itemBuilder: (context, index) {
                        int buttonNumber = currentPageButtons[index];
                        String buttonName =
                            exerciseNames[buttonNumber] ?? 'Ejercicio';
                        return Card(
                          elevation: 3,
                          margin: const EdgeInsets.symmetric(
                            horizontal: 4,
                            vertical: 6,
                          ),
                          child: ListTile(
                            onTap: () => _onButtonPressed(buttonNumber),
                            leading: CircleAvatar(
                              backgroundColor: Theme.of(
                                context,
                              ).colorScheme.primary,
                              foregroundColor: Colors.white,
                              child: Text('$buttonNumber'),
                            ),
                            title: Text(buttonName),
                            trailing: const Icon(Icons.arrow_forward_ios),
                          ),
                        );
                      },
                    ),
            ),
            // Controles de navegación
            Padding(
              padding: const EdgeInsets.only(top: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    onPressed: _currentPage > 0 ? _previousPage : null,
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Anterior'),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 10,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${_currentPage + 1}/$_totalPages',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  ElevatedButton.icon(
                    onPressed: _currentPage < _totalPages - 1
                        ? _nextPage
                        : null,
                    icon: const Icon(Icons.arrow_forward),
                    label: const Text('Siguiente'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
