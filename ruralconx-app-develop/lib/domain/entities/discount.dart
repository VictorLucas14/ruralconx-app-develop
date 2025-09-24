
class Discount {

  int numOfDays;
  double? value;

  Discount(this.numOfDays, this.value);

  String getDiscountMessage() {
    return "${(value! * 100).toInt()}% de descuento aplicado en tu compra";
  }

  String getRemainingMessage(int currentDays) {
    int remainingDays = numOfDays - currentDays;
    if (remainingDays == 1) {
      return "Reserva $remainingDays día más para obtener un ${(value! * 100).toInt()}% de descuento en tu compra";
    } else {
      return "Reserva $remainingDays días más para obtener un ${(value! * 100).toInt()}% de descuento en tu compra";
    }
  }

  @override
  String toString() {
    return "{numOfDays: $numOfDays, discount: ${(value! * 100).toInt()}}";
  }

}