// Aquí definimos cómo es un "Estudiante" y la lógica de sus datos.

class Student {
  String nombre;
  List<double> notas;

  Student(this.nombre, this.notas);

  // Calcula el promedio de este estudiante
  double get promedio {
    if (notas.isEmpty) return 0;
    return notas.reduce((a, b) => a + b) / notas.length;
  }

  @override
  String toString() {
    return 'Nombre: $nombre | Notas: ${notas.join(", ")} | Promedio: ${promedio.toStringAsFixed(2)}';
  }
}
