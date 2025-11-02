import 'package:flutter/material.dart';
import '../molecules/resultado_card.dart';

class PanelResultados extends StatelessWidget {
  final double montoFinal;
  final double? depositoMensual;
  final int? anios;

  const PanelResultados({
    Key? key,
    required this.montoFinal,
    this.depositoMensual,
    this.anios,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // Cálculos adicionales
    double totalDepositado = (depositoMensual ?? 0) * 12 * (anios ?? 0);
    double ganancias = montoFinal - totalDepositado;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Título
        Text(
          "Resumen de tu Inversión",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 24),

        // Card principal: Monto final
        ResultadoCard(
          titulo: "Monto Final Total",
          valor: "\$${montoFinal.toStringAsFixed(2)}",
          icono: Icons.account_balance_wallet,
          color: Colors.green,
        ),

        SizedBox(height: 16),

        // Card: Total depositado
        if (depositoMensual != null && anios != null)
          ResultadoCard(
            titulo: "Total Depositado",
            valor: "\$${totalDepositado.toStringAsFixed(2)}",
            icono: Icons.savings,
            color: Colors.blue,
          ),

        SizedBox(height: 16),

        // Card: Ganancias
        if (depositoMensual != null && anios != null)
          ResultadoCard(
            titulo: "Ganancias Generadas",
            valor: "\$${ganancias.toStringAsFixed(2)}",
            icono: Icons.trending_up,
            color: Colors.orange,
          ),
      ],
    );
  }
}