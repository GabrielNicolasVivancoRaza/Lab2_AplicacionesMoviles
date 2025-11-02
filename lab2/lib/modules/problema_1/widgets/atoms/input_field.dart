import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class InputField extends StatelessWidget {
  final TextEditingController controller;
  final String textoEtiqueta;
  final IconData? icono;

  const InputField({
    super.key,
    required this.controller,
    required this.textoEtiqueta,
    this.icono,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: TextFormField(
        controller: controller,
        keyboardType: const TextInputType.numberWithOptions(decimal: true),
        inputFormatters: [
          FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,2}')),
        ],
        decoration: InputDecoration(
          labelText: textoEtiqueta,
          icon: icono != null ? Icon(icono) : null,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        validator: (valor) {
          if (valor == null || valor.isEmpty) {
            return 'Este campo es obligatorio';
          }
          if (double.tryParse(valor) == null) {
            return 'Por favor ingrese un número válido';
          }
          return null;
        },
      ),
    );
  }
}