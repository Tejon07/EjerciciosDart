// 📁 view/calculator_view.dart
// Esta clase maneja la interacción con el usuario (entrada y salida por consola).

import 'dart:io';
import '../controller/calculator_controller.dart';

class CalculatorView {
  final CalculatorController _controller = CalculatorController();

  void mostrarMenu() {
    int opcion = 0;

    // Bucle que se repite hasta que el usuario elija salir
    while (opcion != 5) {
      print('\n MENU');
      print('1. Sumar');
      print('2. Restar');
      print('3. Multiplicar');
      print('4. Dividir');
      print('5. Salir');
      stdout.write('Elige una opción: ');
      opcion = int.tryParse(stdin.readLineSync() ?? '') ?? 0;

      if (opcion == 5) {
        print('Chau');
        break;
      }

      if (opcion < 1 || opcion > 5) {
        print('Opción inválida. Intenta de nuevo.');
        continue;
      }

      // Pide los números al usuario
      stdout.write('Ingresa el primer número: ');
      double num1 = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

      stdout.write('Ingresa el segundo número: ');
      double num2 = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

      try {
        double? resultado = _controller.ejecutarOperacion(opcion, num1, num2);
        print('El resultado es: $resultado');
      } catch (e) {
        print('Error: ${e.toString()}');
      }
    }
  }
}
