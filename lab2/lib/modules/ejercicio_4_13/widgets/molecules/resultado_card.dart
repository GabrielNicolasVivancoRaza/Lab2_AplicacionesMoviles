import 'package:flutter/material.dart';

class ResultadoCard extends StatelessWidget {
  final String titulo;
  final String valor;

  const ResultadoCard({
    Key? key,
    required this.titulo,
    required this.valor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      "$titulo: $valor",
      style: TextStyle(fontSize: 16),
    );
  }
}
