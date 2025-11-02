import 'package:flutter/material.dart';
import '../controller/ventas_controller.dart';
import '../widgets/organisms/formulario_cantidad.dart';

class PaginaCantidad extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => _PaginaCantidad();
}

class _PaginaCantidad extends State<PaginaCantidad>{
  final controller = VentasController();
  final cantidadCtrl = TextEditingController();

  void _ingresarCantidadVentas() {
    final error = controller.ingresarCantidad(cantidadCtrl.text);

    // si hay error, muéstralo
    if(!error.contains("cantidad ingresa")) {
      ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error))
      );
      return;
    }

    // Extraer la cantidad como int
    final cantidad = int.parse(cantidadCtrl.text);

    // Navegar a la pantalla de montos
    Navigator.pushNamed(context, '/montos', arguments: cantidad);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cantidad de ventas'),
      ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: FormularioCantidad(
            cantidadController: cantidadCtrl,
            onIngresar: _ingresarCantidadVentas,
          ),
        ),
    );
  }
}