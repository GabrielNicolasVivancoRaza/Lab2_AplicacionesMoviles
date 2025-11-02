import 'package:flutter/material.dart';
import '../../model/factura.dart';

class TarjetaResumen extends StatelessWidget {
  final FacturaModelo factura;
  const TarjetaResumen({super.key, required this.factura});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Factura del Cliente',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),

            ),

            _crearFilaDetalle('Subtotal:', factura.subtotal),
            _crearFilaDetalle('Descuento (20%):', factura.descuento, esNegativo: true),
            const Divider(),
            _crearFilaDetalle('Base Imponible:', factura.baseImponible, esNegrita: true),
            _crearFilaDetalle('IVA (15%):', factura.iva),
            const Divider(thickness: 2),
            _crearFilaDetalle('TOTAL A PAGAR:', factura.totalAPagar, esTotal: true),

            const SizedBox(height: 30),

            const Text(

              'Vendedor',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            _crearFilaDetalle(
                'Sueldo a Ganar (Comisión 10%):',
                factura.sueldoVendedor,
                esTotal: true,
                color: Colors.green.shade700
            ),
          ],
        ),
      ),
    );
  }

  Widget _crearFilaDetalle(String etiqueta, double valor, {bool esNegativo = false, bool esNegrita = false, bool esTotal = false, Color? color}) {
    final estilo = TextStyle(
      fontSize: esTotal ? 17 : 15,
      fontWeight: esNegrita || esTotal ? FontWeight.bold : FontWeight.normal,
      color: color ?? (esNegativo ? Colors.red : Colors.black87),
    );
    final signo = esNegativo ? '-' : '';

    return Padding(

      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(etiqueta, style: estilo),
          Text('$signo\$${valor.toStringAsFixed(2)}', style: estilo),
        ],
      ),
    );
  }
}