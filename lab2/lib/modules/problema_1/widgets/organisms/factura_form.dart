import 'package:flutter/material.dart';
import '../atoms/input_field.dart';

class FormularioFactura extends StatefulWidget {
  final Function(double) alEnviar;

  const FormularioFactura({super.key, required this.alEnviar});

  @override
  State<FormularioFactura> createState() => _EstadoFormularioFactura();
}

class _EstadoFormularioFactura extends State<FormularioFactura> {
  final _controladorSubtotal = TextEditingController();
  final _claveFormulario = GlobalKey<FormState>();

  void _manejarEnvio() {
    if (_claveFormulario.currentState!.validate()) {
      final double subtotal = double.parse(_controladorSubtotal.text);
      widget.alEnviar(subtotal);
    }
  }

  @override
  void dispose() {
    _controladorSubtotal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _claveFormulario,
      child: Column(
        children: [
          InputField(
            controller: _controladorSubtotal,
            textoEtiqueta: 'Monto total de la compra',
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _manejarEnvio,
            child: const Text('Generar Factura y Sueldo'),
          ),
        ],
      ),
    );
  }
}