import '../model/factura.dart';

class FacturaController {

  static FacturaModelo calcularFactura(double subtotal) {
    const double tasaIva = 0.15;
    const double tasaDescuento = 0.20;
    const double limiteDescuento = 2000;
    const double tasaComisionVendedor = 0.10;

    double descuento = (subtotal > limiteDescuento) ? (subtotal * tasaDescuento) : 0.0;
    double baseImponible = subtotal - descuento;
    double iva = baseImponible * tasaIva;
    double totalAPagar = baseImponible + iva;
    double sueldoVendedor = baseImponible * tasaComisionVendedor;

    return FacturaModelo(
      subtotal: subtotal,
      descuento: descuento,
      baseImponible: baseImponible,
      iva: iva,
      totalAPagar: totalAPagar,
      sueldoVendedor: sueldoVendedor,
    );
  }
}