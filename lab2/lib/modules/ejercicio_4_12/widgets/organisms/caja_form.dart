import 'package:flutter/material.dart';
import '../molecules/product_row.dart';
import '../../model/producto.dart';
import '../../controller/caja_controller.dart';

class CajaForm extends StatefulWidget {
  final Function(double) onCalculate;

  const CajaForm({super.key, required this.onCalculate});

  @override
  State<CajaForm> createState() => _CajaFormState();
}

class _CajaFormState extends State<CajaForm> {

  final List<Producto> _productos = [
    Producto(id: 'b20', nombre: 'Billetes de \$20', valor: 20.0),
    Producto(id: 'b10', nombre: 'Billetes de \$10', valor: 10.0),
    Producto(id: 'b5', nombre: 'Billetes de \$5', valor: 5.0),
    Producto(id: 'm1', nombre: 'Monedas de \$1', valor: 1.0),
    Producto(id: 'm50', nombre: 'Monedas de 50¢', valor: 0.50),
    Producto(id: 'm25', nombre: 'Monedas de 25¢', valor: 0.25,),
  ];

  void _calculate() {
    final Map<String, int> conteos = {};
    for (var p in _productos) {
      conteos[p.id] = int.tryParse(p.controlador.text) ?? 0;
    }

    final double total = CajaController.calcularTotal(conteos);

    widget.onCalculate(total);
  }

  @override
  void dispose() {
    for (var p in _productos) {
      p.controlador.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ListView.builder(
          itemCount: _productos.length,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return ProductRow(producto: _productos[index]);
          },
        ),
        const SizedBox(height: 24),
        ElevatedButton(
          onPressed: _calculate,
          child: const Text('Calcular Total en Caja'),
        )
      ],
    );
  }
}