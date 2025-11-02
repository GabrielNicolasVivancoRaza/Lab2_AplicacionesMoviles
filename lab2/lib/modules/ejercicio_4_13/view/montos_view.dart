import 'package:flutter/material.dart';
import '../controller/ventas_controller.dart';
import '../widgets/organisms/formulario_montos.dart';

class MontosView extends StatefulWidget {
  @override
  State<MontosView> createState() => _MontosViewState();
}

class _MontosViewState extends State<MontosView> {
  final ventasController = VentasController();
  late int cantidadVentas;
  List<TextEditingController> montosControllers = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    cantidadVentas = ModalRoute.of(context)!.settings.arguments as int;

    // crear N textControllers
    for (int i = 0; i < cantidadVentas; i++) {
      montosControllers.add(TextEditingController());
    }
  }

  void _calcular() {
    ventasController.montoTotal = 0;
    ventasController.ventasMenorDizMil = 0;
    ventasController.ventasEntreDiezMilYVeinteMil = 0;
    ventasController.ventasSuperiorAVeinteMil = 0;

    for (var ctrl in montosControllers) {
      final error = ventasController.ingresarVenta(ctrl.text);
      if (!error.contains("ingresado")) {
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(error))
        );
        return;
      }

      ventasController.procesarVenta(int.parse(ctrl.text));
      ventasController.montoTotal += int.parse(ctrl.text);
    }

    Navigator.pushNamed(
      context,
      '/resultado',
      arguments: ventasController,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Ingresar Montos')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: FormularioMontos(
          cantidadVentas: cantidadVentas,
          montosControllers: montosControllers,
          onCalcular: _calcular,
        ),
      ),
    );
  }
}
