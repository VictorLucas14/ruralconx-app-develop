import 'package:flutter/material.dart';
import 'dimen.dart';

class Styles {

  /// SAN FRANCISCO -----------------------------------------------------------

  /// Small

  static TextStyle defaultTiny(Color color) {
    return TextStyle(
        color: color,
        //fontFamily: Constants.SAN_FRANCISCO,
        fontSize: Dimen.TEXT_TINY);
  }

  /// Small

  static TextStyle defaultSmall(Color color) {
    return TextStyle(
        color: color,
        //fontFamily: Constants.SAN_FRANCISCO,
        fontSize: Dimen.TEXT_SMALL);
  }

  /// Normal

  static TextStyle defaultNormal(Color color) {
    return TextStyle(
        color: color,
        //fontFamily: Constants.SAN_FRANCISCO,
        //fontWeight: FontWeight.normal,
        fontSize: Dimen.TEXT_NORMAL);
  }

  static TextStyle defaultNormalBold(Color color) {
    return TextStyle(
        color: color,
        //fontFamily: Constants.SAN_FRANCISCO,
        fontWeight: FontWeight.bold,
        fontSize: Dimen.TEXT_NORMAL);
  }

  /// Large

  static TextStyle defaultLarge(Color color) {
    return TextStyle(
        color: color,
        //fontFamily: Constants.SAN_FRANCISCO,
        fontSize: Dimen.TEXT_LARGE);
  }

  static TextStyle defaultLargeBold(Color color) {
    return TextStyle(
        color: color,
        //fontFamily: Constants.SAN_FRANCISCO,
        fontWeight: FontWeight.bold,
        fontSize: Dimen.TEXT_LARGE);
  }

  /// Extra Large

  static TextStyle defaultExtraLarge(Color color) {
    return TextStyle(
        color: color,
        //fontFamily: Constants.SAN_FRANCISCO,
        fontSize: Dimen.TEXT_EXTRA_LARGE);
  }

  static TextStyle defaultExtraLargeBold(Color color) {
    return TextStyle(
        color: color,
        //fontFamily: Constants.SAN_FRANCISCO,
        fontWeight: FontWeight.bold,
        fontSize: Dimen.TEXT_EXTRA_LARGE);
  }

  /// Gigantic

  static TextStyle defaultGigantic(Color color) {
    return TextStyle(
        color: color,
        //fontFamily: Constants.SAN_FRANCISCO,
        fontSize: Dimen.TEXT_GIGANTIC);
  }

  static TextStyle defaultGiganticBold(Color color) {
    return TextStyle(
        color: color,
        //fontFamily: Constants.SAN_FRANCISCO,
        fontWeight: FontWeight.bold,
        fontSize: Dimen.TEXT_GIGANTIC);
  }

}