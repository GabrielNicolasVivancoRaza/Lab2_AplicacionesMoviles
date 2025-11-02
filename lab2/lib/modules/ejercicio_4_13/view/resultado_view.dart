import 'package:flutter/material.dart';
import '../controller/ventas_controller.dart';
import '../widgets/organisms/panel_resultados.dart';

class ResultadoView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = ModalRoute.of(context)!.settings.arguments as VentasController;

    return Scaffold(
      appBar: AppBar(title: Text("Resultados")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: PanelResultados(
          ventasMenorDizMil: controller.ventasMenorDizMil,
          ventasEntreDiezMilYVeinteMil: controller.ventasEntreDiezMilYVeinteMil,
          ventasSuperiorAVeinteMil: controller.ventasSuperiorAVeinteMil,
          montoTotal: controller.montoTotal,
        ),
      ),
    );
  }
}
