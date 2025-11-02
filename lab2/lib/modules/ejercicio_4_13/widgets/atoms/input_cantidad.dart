import 'package:flutter/material.dart';

class InputCantidad extends StatelessWidget{
  final TextEditingController controller;
  final String label;


  InputCantidad({required this.controller, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(

        ),
      ),
      keyboardType: TextInputType.number,
    );
  }

}
