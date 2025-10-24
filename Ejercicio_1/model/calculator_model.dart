
class CalculatorModel {
  // Método para sumar dos números
  double sumar(double a, double b) => a + b;

  // Método para restar dos números
  double restar(double a, double b) => a - b;

  // Método para multiplicar dos números
  double multiplicar(double a, double b) => a * b;

  // Método para dividir dos números (controlando división por cero)
  double dividir(double a, double b) {
    if (b == 0) {
      throw Exception('No se puede dividir entre cero');
    }
    return a / b;
  }
}
