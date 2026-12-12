mixin TarifRental {
  double hitungtotalrental(double harga, int hari, int unit) {
    double total = harga * hari * unit;

    if (unit > 2) {
      total = total + ((unit - 2) * 75000 * hari);
    }

    if (hari > 4) {
      total = total * 0.85;
    }

    return total;
  }
}