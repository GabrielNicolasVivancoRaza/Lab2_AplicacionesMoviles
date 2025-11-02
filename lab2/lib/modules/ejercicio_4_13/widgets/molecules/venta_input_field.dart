import 'package:flutter/material.dart';
import '../atoms/input_venta.dart';

class VentaInputField extends StatelessWidget {
  final TextEditingController controller;
  final int numeroVenta;

  const VentaInputField({
    Key? key,
    required this.controller,
    required this.numeroVenta,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: InputVenta(
        controller: controller,
        label: "Monto venta #$numeroVenta",
      ),
    );
  }
}
