class FacturaModelo {
  final double subtotal;
  final double descuento;
  final double baseImponible;
  final double iva;
  final double totalAPagar;
  final double sueldoVendedor;

  FacturaModelo({
    required this.subtotal,
    required this.descuento,
    required this.baseImponible,
    required this.iva,
    required this.totalAPagar,
    required this.sueldoVendedor,
  });
}