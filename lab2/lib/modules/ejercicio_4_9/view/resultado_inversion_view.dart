import 'package:flutter/material.dart';
import '../widgets/organisms/panel_resultados.dart';

class ResultadoView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Map<String, dynamic> args = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    final double montoFinal = args['montoFinal'];
    final double depositoMensual = args['depositoMensual'];
    final int anios = args['anios'];

    return Scaffold(
      appBar: AppBar(
        title: Text("RESULTADO FINAL"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Icono de éxito
            Container(
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check_circle,
                size: 60,
                color: Colors.green,
              ),
            ),
            SizedBox(height: 24),

            // ORGANISM: Panel completo de resultados
            PanelResultados(
              montoFinal: montoFinal,
              depositoMensual: depositoMensual,
              anios: anios,
            ),

            SizedBox(height: 24),

            // Botón para volver
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: Icon(Icons.arrow_back),
              label: Text("Nueva Inversión"),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}