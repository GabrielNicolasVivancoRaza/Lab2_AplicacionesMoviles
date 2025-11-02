import '../model/estudiante.dart';

class EdadController {
  final List<Estudiante> estudiantes = [];

  void agregarEstudiante(Estudiante e) {
    estudiantes.add(e);
  }

  void eliminarEstudianteAt(int index) {
    if (index >= 0 && index < estudiantes.length) {
      estudiantes.removeAt(index);
    }
  }

  double promedioEdades() {
    if (estudiantes.isEmpty) return 0.0;
    int suma = estudiantes.fold(0, (prev, e) => prev + e.edad);
    return suma / estudiantes.length;
  }

  int cantidad() => estudiantes.length;
}
