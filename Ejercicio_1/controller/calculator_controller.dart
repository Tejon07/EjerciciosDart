// Esta clase conecta la vista con el modelo. Procesa la lógica intermedia.

import '../model/calculator_model.dart';

class CalculatorController {
  final CalculatorModel _model = CalculatorModel();

  // Este método ejecuta la operación según la opción elegida
  double? ejecutarOperacion(int opcion, double num1, double num2) {
    switch (opcion) {
      case 1:
        return _model.sumar(num1, num2);
      case 2:
        return _model.restar(num1, num2);
      case 3:
        return _model.multiplicar(num1, num2);
      case 4:
        return _model.dividir(num1, num2);
      default:
        return null; // Si elige "Salir" o una opción inválida
    }
  }
}
