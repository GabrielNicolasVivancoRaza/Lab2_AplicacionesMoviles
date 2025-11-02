import 'package:flutter/material.dart';
import '../controller/factura_controller.dart';
import '../model/factura.dart';
import '../widgets/molecules/resumen_card.dart';
import '../widgets/organisms/factura_form.dart';

class FacturaVista extends StatefulWidget {
  const FacturaVista({super.key});

  @override
  State<FacturaVista> createState() => _EstadoFacturaVista();
}

class _EstadoFacturaVista extends State<FacturaVista> {
  FacturaModelo? _facturaCalculada;

  void _alEnviarFormulario(double subtotal) {
    final factura = FacturaController.calcularFactura(subtotal);

    setState(() {
      _facturaCalculada = factura;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Generar Factura'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            FormularioFactura(
              alEnviar: _alEnviarFormulario,
            ),

            const SizedBox(height: 30),

            // 2. El resultado (solo se muestra si no es null)
            if (_facturaCalculada != null)
              TarjetaResumen(factura: _facturaCalculada!),
          ],
        ),
      ),
    );
  }
}