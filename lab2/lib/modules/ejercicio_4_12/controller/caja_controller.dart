class CajaController {

  static double calcularTotal(Map<String, int> conteos) {
    // --- Variables en español ---
    double totalBilletes =
        (conteos['b20']! * 20.0) +
            (conteos['b10']! * 10.0) +
            (conteos['b5']! * 5.0);

    double totalMonedas =
        (conteos['m1']! * 1.0) +
            (conteos['m50']! * 0.50) +
            (conteos['m25']! * 0.25);

    return totalBilletes + totalMonedas;
  }
}