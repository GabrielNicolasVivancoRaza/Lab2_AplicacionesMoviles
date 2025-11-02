import 'package:flutter/material.dart';
import '../controller/edad_controller.dart';
import '../widgets/organisms/edad_form.dart';
import '../widgets/molecules/student_card.dart';
import '../model/estudiante.dart';
import '../../../core/utils/format_utils.dart';

class EdadView extends StatefulWidget {
  @override
  _EdadViewState createState() => _EdadViewState();
}

class _EdadViewState extends State<EdadView> {
  final EdadController _controller = EdadController();

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final avg = _controller.promedioEdades();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Ejercicio 4.10 - Edad promedio'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            EdadForm(controller: _controller, onUpdate: _refresh),
            const SizedBox(height: 20),

            Text(
              'Lista de estudiantes (${_controller.cantidad()})',
              style: Theme.of(context).textTheme.titleLarge,
            ),

            const SizedBox(height: 8),

            ..._controller.estudiantes.map((estudiante) {
              return StudentCard(estudiante: estudiante);
            }).toList(),

            const SizedBox(height: 20),

            if (_controller.estudiantes.isNotEmpty)
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Resumen',
                          style: Theme.of(context).textTheme.titleLarge),
                      const SizedBox(height: 8),
                      Text(
                          'Cantidad de estudiantes: ${_controller.cantidad()}'),
                      const SizedBox(height: 6),
                      Text(
                          'Edad promedio: ${FormatUtils.twoDecimals(avg)} años'),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
