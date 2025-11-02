import 'package:flutter/material.dart';
import '../atoms/product_input.dart';
import '../../model/producto.dart';

class ProductRow extends StatelessWidget {
  final Producto producto;

  const ProductRow({super.key, required this.producto});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(producto.icono, color: Theme.of(context).primaryColor),
              const SizedBox(width: 12),
              Text(producto.nombre, style: const TextStyle(fontSize: 16)),
            ],
          ),
          ProductInput(controller: producto.controlador),
        ],
      ),
    );
  }
}