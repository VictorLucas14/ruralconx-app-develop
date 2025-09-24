
class Parser {

  static String getMonth(int month) {
    switch (month) {
      case 1:
        return "Enero";
      case 2:
        return "Febrero";
      case 3:
        return "Marzo";
      case 4:
        return "Abril";
      case 5:
        return "Mayo";
      case 6:
        return "Junio";
      case 7:
        return "Julio";
      case 8:
        return "Agosto";
      case 9:
        return "Septiembre";
      case 10:
        return "Octubre";
      case 11:
        return "Noviembre";
      case 12:
        return "Diciembre";
    }
    return "";
  }

  static DateTime getDateTime(String date) {
    List<String> parts = date.split("/");
    return DateTime(int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
  }

  static String getTens(int value) {
    if (value > 9) {
      return value.toString();
    } else {
      return "0$value";
    }
  }

  static String getCardNumberFormatted(String cardNumber) {
    return cardNumber.substring(0, 4) +
        " " +
        cardNumber.substring(4, 8) +
        " " +
        cardNumber.substring(8, 12) +
        " " +
        cardNumber.substring(12, 16);
  }

  static String getCardNumberHidden(String cardNumber) {
    if (cardNumber.isEmpty) {
      return "null";
    } else if (cardNumber == "Google Pay") {
      return "Google Pay";
    } else {
      return "**** **** **** " + cardNumber.substring(12, 16);
    }
  }

  static int getDiscountFormat(double number) {
    int roundedNumber = (number * 100).round();
    int remainder = roundedNumber % 10;
    if (remainder <= 5) {
      return roundedNumber - remainder;
    } else {
      return roundedNumber + (10 - remainder);
    }
  }



}