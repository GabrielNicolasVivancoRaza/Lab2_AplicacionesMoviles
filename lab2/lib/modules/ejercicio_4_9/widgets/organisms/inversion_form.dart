import 'package:flutter/material.dart';
import '../atoms/boton_calcular_inversion.dart';
import '../molecules/formulario_inversion_section.dart';

class InversionForm extends StatelessWidget {
  final TextEditingController depositoController;
  final TextEditingController aniosController;
  final VoidCallback onCalcular;

  const InversionForm({
    Key? key,
    required this.depositoController,
    required this.aniosController,
    required this.onCalcular,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Título del formulario
            Text(
              "Datos de Inversión",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20),

            // Molecule: Sección de inputs
            FormularioInversionSection(
              depositoController: depositoController,
              aniosController: aniosController,
            ),

            SizedBox(height: 24),

            // Atom: Botón calcular
            BotonCalcular(onPressed: onCalcular),
          ],
        ),
      ),
    );
  }
}