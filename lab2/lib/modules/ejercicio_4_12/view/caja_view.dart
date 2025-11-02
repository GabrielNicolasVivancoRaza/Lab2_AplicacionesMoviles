import 'package:flutter/material.dart';
import '../widgets/organisms/caja_form.dart';

class CajaView extends StatefulWidget {
  const CajaView({super.key});

  @override
  State<CajaView> createState() => _CajaViewState();
}

class _CajaViewState extends State<CajaView> {
  double _totalCalculado = 0.0;
  bool _mostrarTotal = false;

  void _onFormCalculate(double total) {
    setState(() {
      _totalCalculado = total;
      _mostrarTotal = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Caja Registradora'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CajaForm(
              onCalculate: _onFormCalculate,
            ),

            const SizedBox(height: 30),

            if (_mostrarTotal)
              Text(
                'Total en Caja: \$${_totalCalculado.toStringAsFixed(2)}',
                style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.green
                ),
              ),
          ],
        ),
      ),
    );
  }
}