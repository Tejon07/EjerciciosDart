// Aquí manejamos la lógica entre la vista y el modelo (CRUD básico).

import '../model/student_model.dart';

class StudentController {
  final List<Student> _estudiantes = [];

  // Agregar un nuevo estudiante
  void agregarEstudiante(String nombre, List<double> notas) {
    _estudiantes.add(Student(nombre, notas));
  }

  // Buscar un estudiante por nombre
  Student? buscarEstudiante(String nombre) {
    for (var estudiante in _estudiantes) {
      if (estudiante.nombre.toLowerCase() == nombre.toLowerCase()) {
        return estudiante;
      }
    }
    return null;
  }

  // Obtener todos los estudiantes
  List<Student> obtenerTodos() {
    return _estudiantes;
  }

  // Calcular el promedio general de todos los estudiantes
  double calcularPromedioGeneral() {
    if (_estudiantes.isEmpty) return 0;
    double suma = 0;
    for (var estudiante in _estudiantes) {
      suma += estudiante.promedio;
    }
    return suma / _estudiantes.length;
  }
}
