import 'package:flutter/material.dart';

import '../modules/ejercicio_4_9/view/home_inversion_view.dart';
import '../modules/ejercicio_4_9/view/resultado_inversion_view.dart' as inversion;
import '../modules/ejercicio_4_10/view/edad_view.dart';
import '../modules/ejercicio_4_12/view/caja_view.dart';
import '../modules/ejercicio_4_13/view/ventasCantidad_view.dart';
import '../modules/ejercicio_4_13/view/montos_view.dart';
import '../modules/ejercicio_4_13/view/resultado_view.dart' as ventas;
import '../modules/problema_1/view/factura_view.dart';


class AppRoutes {
  static const String home = '/';

  static const String ejercicio49 = '/ejercicio_4_9';
  static const String ejercicio410 = '/ejercicio_4_10';
  static const String ejercicio412 = '/ejercicio_4_12';
  static const String ejercicio413 = '/ejercicio_4_13';
  static const String problema1 = '/problema_1';


  static Map<String, WidgetBuilder> get routes {
    return {
      home: (context) => HomeScreen(),
      ejercicio49: (context) => HomeView(),
      ejercicio410: (context) => EdadView(),
      ejercicio412: (context) => CajaView(),


      ejercicio413: (context) => PaginaCantidad(),
      '/montos': (context) => MontosView(),
      '/resultado': (context) => ventas.ResultadoView(),
      '/resultado_inversion': (context) => inversion.ResultadoView(),
      
      problema1: (context) => FacturaVista(),
    };
  }
}

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Laboratorio 2 - Menú'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [

            ListTile(
              title: Text('Ejercicio 4.9 - Inversión'),
              subtitle: Text('Alison'),
              trailing: Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, AppRoutes.ejercicio49),
            ),
            Divider(),


            ListTile(
              title: Text('Ejercicio 4.10 - Edad promedio de salones'),
              subtitle: Text('David'),
              trailing: Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, AppRoutes.ejercicio410),
            ),
            Divider(),

            ListTile(
              title: Text('Ejercicio 4.12 - Caja Registradora'),
              subtitle: Text('Samir'), 
              trailing: Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, AppRoutes.ejercicio412),
            ),
            Divider(),

            ListTile(
              title: Text('Ejercicio 4.13 - Ventas'),
              subtitle: Text('Gabriel'),
              trailing: Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, AppRoutes.ejercicio413),
            ),
            Divider(),

            ListTile(
              title: Text('Problema 1 - Generar Factura'),
              subtitle: Text('Samir'), 
              trailing: Icon(Icons.chevron_right),
              onTap: () => Navigator.pushNamed(context, AppRoutes.problema1),
            ),
            Divider(),

            Text('Los demás ejercicios están disponibles en sus carpetas.'),
//AQUI VAN PONIENDO SUS EJERCICIOS PARA QUE LAS RUTAS VAYAN A SUS EJERCICIOS AUTOMATICAMENTE
// ListTile(
//   title: Text('Ejercicio 4.10 - Edad promedio de salones'),
//   subtitle: Text('David'),
//   trailing: Icon(Icons.chevron_right),
//   onTap: () => Navigator.pushNamed(context, AppRoutes.ejercicio410),
// ),

          ],
        ),
      ),
    );
  }
}
