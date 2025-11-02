import 'package:flutter/material.dart';
import '../atoms/input_inversion.dart';

class FormularioInversionSection extends StatelessWidget {
  final TextEditingController depositoController;
  final TextEditingController aniosController;

  const FormularioInversionSection({
    Key? key,
    required this.depositoController,
    required this.aniosController,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InputInversion(
          controller: depositoController,
          label: "Depósito mensual",
        ),
        SizedBox(height: 16),
        InputInversion(
          controller: aniosController,
          label: "Número de años",
        ),
      ],
    );
  }
}