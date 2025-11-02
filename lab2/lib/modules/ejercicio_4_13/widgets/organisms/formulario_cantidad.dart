import 'package:flutter/material.dart';
import '../atoms/input_cantidad.dart';
import '../atoms/boton_ingresar.dart';

class FormularioCantidad extends StatelessWidget {
  final TextEditingController cantidadController;
  final VoidCallback onIngresar;

  const FormularioCantidad({
    Key? key,
    required this.cantidadController,
    required this.onIngresar,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InputCantidad(
          controller: cantidadController,
          label: "Cantidad de ventas",
        ),
        SizedBox(height: 16),
        BotonIngresarCantidad(onPressed: onIngresar),
      ],
    );
  }
}
