import 'package:flutter/material.dart';
import '../atoms/custom_input.dart';
import '../../model/estudiante.dart';
import '../../controller/edad_controller.dart';
import '../../../../shared/widgets/app_button.dart';

class EdadForm extends StatefulWidget {
  final EdadController controller;
  final VoidCallback onUpdate;

  const EdadForm({required this.controller, required this.onUpdate, Key? key})
      : super(key: key);

  @override
  State<EdadForm> createState() => _EdadFormState();
}

class _EdadFormState extends State<EdadForm> {
  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _edadCtrl = TextEditingController();

  String mensaje = '';

  void _agregar() {
    final String nombre = _nombreCtrl.text.trim();
    final String edadTexto = _edadCtrl.text.trim();

    if (nombre.isEmpty || edadTexto.isEmpty) {
      setState(() {
        mensaje = 'Por favor ingrese el nombre y la edad.';
      });
      return;
    }

    final int? edad = int.tryParse(edadTexto);
    if (edad == null || edad <= 0) {
      setState(() {
        mensaje = 'Ingrese una edad válida (número positivo).';
      });
      return;
    }

    // Agregar el estudiante
    widget.controller.agregarEstudiante(
      Estudiante(nombre: nombre, edad: edad),
    );

    _nombreCtrl.clear();
    _edadCtrl.clear();
    widget.onUpdate();

    setState(() {
      mensaje = 'Estudiante agregado correctamente.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomInput(controller: _nombreCtrl, label: 'Nombre del estudiante'),
        const SizedBox(height: 10),
        CustomInput(
          controller: _edadCtrl,
          label: 'Edad',
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 10),
        AppButton(
          label: 'Agregar estudiante',
          onPressed: _agregar,
          expand: true,
        ),
        const SizedBox(height: 10),
        // Mensaje debajo del botón
        if (mensaje != '')
          Text(
            mensaje,
            style: TextStyle(
              color: mensaje.contains('correctamente')
                  ? Colors.green
                  : Colors.red,
              fontWeight: FontWeight.bold,
            ),
          ),
      ],
    );
  }
}
