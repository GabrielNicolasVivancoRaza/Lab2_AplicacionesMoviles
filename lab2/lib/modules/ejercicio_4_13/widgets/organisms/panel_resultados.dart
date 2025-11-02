import 'package:flutter/material.dart';
import '../molecules/resultado_card.dart';

class PanelResultados extends StatelessWidget {
  final int ventasMenorDizMil;
  final int ventasEntreDiezMilYVeinteMil;
  final int ventasSuperiorAVeinteMil;
  final int montoTotal;

  const PanelResultados({
    Key? key,
    required this.ventasMenorDizMil,
    required this.ventasEntreDiezMilYVeinteMil,
    required this.ventasSuperiorAVeinteMil,
    required this.montoTotal,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ResultadoCard(
          titulo: "Ventas menores a 10,000",
          valor: "$ventasMenorDizMil",
        ),
        SizedBox(height: 8),
        ResultadoCard(
          titulo: "Ventas entre 10,000 y 20,000",
          valor: "$ventasEntreDiezMilYVeinteMil",
        ),
        SizedBox(height: 8),
        ResultadoCard(
          titulo: "Ventas mayores 20,000",
          valor: "$ventasSuperiorAVeinteMil",
        ),
        SizedBox(height: 8),
        ResultadoCard(
          titulo: "Monto total",
          valor: "\$$montoTotal",
        ),
        SizedBox(height: 30),
      ],
    );
  }
}
