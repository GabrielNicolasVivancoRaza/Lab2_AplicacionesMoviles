import 'package:flutter/material.dart';
import '../controller/inversion_controller.dart';
import '../model/inversion_model.dart';
import '../widgets/organisms/inversion_form.dart';

class HomeView extends StatefulWidget {
  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final controller = InversionController();
  final depositoCtrl = TextEditingController();
  final aniosCtrl = TextEditingController();

  void _calcular() {
    // Validar depósito
    final errorDeposito = controller.validarDeposito(depositoCtrl.text);
    if (!errorDeposito.contains("válido")) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorDeposito),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Validar años
    final errorAnios = controller.validarAnios(aniosCtrl.text);
    if (!errorAnios.contains("válidos")) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(errorAnios),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    // Si todo es válido, calcular
    double deposito = double.parse(depositoCtrl.text);
    int anios = int.parse(aniosCtrl.text);

    Inversion inversion = Inversion(deposito, anios, 10);
    double resultado = controller.calcularTotal(inversion);


    Navigator.pushNamed(
      context,
      '/resultado_inversion',
      arguments: {
        'montoFinal': resultado,
        'depositoMensual': deposito,
        'anios': anios,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("CÁLCULO DE INVERSIÓN"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(
              Icons.analytics,
              size: 80,
              color: Theme.of(context).primaryColor,
            ),
            SizedBox(height: 20),

            // ORGANISM: Formulario completo
            InversionForm(
              depositoController: depositoCtrl,
              aniosController: aniosCtrl,
              onCalcular: _calcular,
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    depositoCtrl.dispose();
    aniosCtrl.dispose();
    super.dispose();
  }
}