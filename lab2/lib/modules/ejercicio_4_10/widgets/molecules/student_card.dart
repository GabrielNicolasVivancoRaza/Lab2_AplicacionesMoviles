import 'package:flutter/material.dart';
import '../../model/estudiante.dart';

class StudentCard extends StatelessWidget {
  final Estudiante estudiante;

  const StudentCard({required this.estudiante});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        title: Text(estudiante.nombre),
        subtitle: Text('Edad: ${estudiante.edad} años'),
      ),
    );
  }
}
