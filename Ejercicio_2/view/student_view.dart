// 📁 view/student_view.dart
// Esta parte se encarga de interactuar con el usuario mediante consola.

import 'dart:io';
import '../controller/student_controller.dart';

class StudentView {
  final StudentController _controller = StudentController();

  void mostrarMenu() {
    int opcion = 0;

    while (opcion != 5) {
      print('\n=== GESTOR DE ESTUDIANTES ===');
      print('1. Agregar estudiante');
      print('2. Buscar estudiante por nombre');
      print('3. Mostrar todos los estudiantes');
      print('4. Mostrar promedio general');
      print('5. Salir');
      stdout.write('Elige una opción: ');

      opcion = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

      switch (opcion) {
        case 1:
          _agregarEstudiante();
          break;
        case 2:
          _buscarEstudiante();
          break;
        case 3:
          _mostrarTodos();
          break;
        case 4:
          _mostrarPromedioGeneral();
          break;
        case 5:
          print('Saliendo del programa...');
          break;
        default:
          print('Opción inválida. Intenta de nuevo.');
      }
    }
  }


  void _agregarEstudiante() {
    stdout.write('Ingrese el nombre del estudiante: ');
    String nombre = stdin.readLineSync() ?? '';

    stdout.write('Ingrese las notas separadas por comas (ej: 8,7,9.5): ');
    String inputNotas = stdin.readLineSync() ?? '';
    List<double> notas = inputNotas
        .split(',')
        .map((e) => double.tryParse(e.trim()) ?? 0)
        .toList();

    _controller.agregarEstudiante(nombre, notas);
    print('Estudiante "$nombre" agregado correctamente.');
  }

  void _buscarEstudiante() {
    stdout.write('Ingrese el nombre a buscar: ');
    String nombre = stdin.readLineSync() ?? '';

    var estudiante = _controller.buscarEstudiante(nombre);
    if (estudiante != null) {
      print('${estudiante.toString()}');
    } else {
      print('No se encontró al estudiante "$nombre".');
    }
  }

  void _mostrarTodos() {
    var estudiantes = _controller.obtenerTodos();
    if (estudiantes.isEmpty) {
      print('No hay estudiantes registrados.');
    } else {
      print('\n Lista de estudiantes:');
      for (var e in estudiantes) {
        print(e);
      }
    }
  }

  void _mostrarPromedioGeneral() {
    double promedio = _controller.calcularPromedioGeneral();
    print('Promedio general de todos los estudiantes: ${promedio.toStringAsFixed(2)}');
  }
}
