import 'package:flutter/material.dart';

class Producto {
  final String id;
  final String nombre;
  final double valor;
  final IconData? icono;
  final TextEditingController controlador;

  Producto({
    required this.id,
    required this.nombre,
    required this.valor,
    this.icono,
  }) : controlador = TextEditingController(text: '0');
}