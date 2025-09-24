import 'package:flutter/cupertino.dart';
import 'package:ruralconx/utils/icons.dart';

class Mapper {

  static final Map<int, IconData> _offerTypes = {
    0: AppIcons.coffee,
    1: AppIcons.food,
  };

  static IconData? getIconFromOffer(int? offerType) {
    return _offerTypes[offerType];
  }

  static String? getSpaceTypeFromId(int? spaceType) {
    switch(spaceType) {
      case 0: return "Coworking";
      case 1: return "Restaurante";
      case 2: return "Cafeteria";
      case 3: return "Biblioteca";
      case 4: return "Espacio";
      case 5: return "Otro";
    }
    return null;
  }

}