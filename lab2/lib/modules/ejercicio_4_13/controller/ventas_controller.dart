class VentasController{
  int ventasMenorDizMil = 0;
  int ventasEntreDiezMilYVeinteMil = 0;
  int ventasSuperiorAVeinteMil = 0;
  int montoTotal = 0;

  String ingresarCantidad(String cantidad){
    if(cantidad.isEmpty){
      return "Debe ingresar una cantidad";
    }

    final cantidadIngresada = int.tryParse(cantidad);

    if(cantidadIngresada == null){
      return "Debe ingresar un numero positivo";
    }

    if(cantidadIngresada <= 0){
      return "Debe ingresar un numero positivo";
    }

    return "La cantidad ingresa es ${cantidadIngresada.toString()}";
  }

  String ingresarVenta(String montoIngresado){
    if(montoIngresado.isEmpty){
      return "Debe ingresar un monto";
    }

    final monto = int.tryParse(montoIngresado);

    if(monto == null){
      return "Debe ingresar un numero";
    }

    if(monto <=0){
      return "Debe ingresar un numero positivo";
    }

    return "El monto ingresado es: ${monto.toString()}";

  }

  void procesarVenta(int monto){
    if (monto < 10000){
      ventasMenorDizMil++;
    }else if(monto >= 10000 && monto <= 20000){
      ventasEntreDiezMilYVeinteMil++;
    }else{
      ventasSuperiorAVeinteMil++;
    }
  }
}