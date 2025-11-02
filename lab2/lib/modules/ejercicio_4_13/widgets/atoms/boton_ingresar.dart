import 'package:flutter/material.dart';

class BotonIngresarCantidad extends StatelessWidget{

  final VoidCallback onPressed;

  BotonIngresarCantidad({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
          child: Text("Ingresar Cantidad"),
    );
  }
}
