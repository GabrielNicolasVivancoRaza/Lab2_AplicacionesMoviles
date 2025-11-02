import 'package:flutter/material.dart';
import '../molecules/venta_input_field.dart';
import '../atoms/boton_calcular.dart';

class FormularioMontos extends StatelessWidget {
  final int cantidadVentas;
  final List<TextEditingController> montosControllers;
  final VoidCallback onCalcular;

  const FormularioMontos({
    Key? key,
    required this.cantidadVentas,
    required this.montosControllers,
    required this.onCalcular,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...List.generate(cantidadVentas, (i) {
          return VentaInputField(
            controller: montosControllers[i],
            numeroVenta: i + 1,
          );
        }),
        SizedBox(height: 20),
        BotonCalcular(onPressed: onCalcular),
      ],
    );
  }
}
