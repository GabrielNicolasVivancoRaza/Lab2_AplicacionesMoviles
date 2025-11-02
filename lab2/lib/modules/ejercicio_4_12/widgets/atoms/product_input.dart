import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ProductInput extends StatelessWidget {
  final TextEditingController controller;

  const ProductInput({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 80,
      child: TextFormField(
        controller: controller,
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Req.';
          }
          if (int.tryParse(value) == null) {
            return 'Inv.';
          }
          return null;
        },
      ),
    );
  }
}