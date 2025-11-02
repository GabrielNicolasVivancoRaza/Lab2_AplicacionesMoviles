import '../model/inversion_model.dart';

class InversionController {
  
  // Validar depósito mensual
  String validarDeposito(String texto) {
    if (texto.isEmpty) {
      return "El depósito mensual no puede estar vacío";
    }
    
    final deposito = double.tryParse(texto);
    
    if (deposito == null) {
      return "Ingrese un número válido";
    }
    
    if (deposito <= 0) {
      return "El depósito debe ser mayor a cero";
    }
    
    return "Depósito válido";
  }
  
  // Validar años
  String validarAnios(String texto) {
    if (texto.isEmpty) {
      return "Los años no pueden estar vacíos";
    }
    
    final anios = int.tryParse(texto);
    
    if (anios == null) {
      return "Ingrese un número entero válido";
    }
    
    if (anios <= 0) {
      return "Los años deben ser mayor a cero";
    }
    
    if (anios > 100) {
      return "Los años no pueden ser mayor a 100";
    }
    
    return "Años válidos";
  }
  
  double calcularTotal(Inversion inversion) {
    double total = 0;

    for (int i = 1; i <= inversion.anios; i++) {

      //total anual
      double depositoAnual = inversion.depositoMensual * 12;

      //total acumulado
      total = total + depositoAnual;

      //interes anual
      double interes = total * inversion.interesAnual / 100;

      // acum interes + total
      total = total + interes;
    }

    return total;
  }
}
