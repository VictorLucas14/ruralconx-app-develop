import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class Log {

  static void info(Object? object) {
    if (kDebugMode) {
      if (object == "") {
        print("RURAL-INFO");
      } else if (object.toString().startsWith("---")) {
        print("RURAL-INFO $object");
      } else {
        print("RURAL-INFO -> $object");
      }
    }
  }

  static void error(Object? object) {
    if (kDebugMode) {
      if (object == "") {
        print("RURAL-ERROR");
      } else {
        print("RURAL-ERROR -> $object");
      }
    }
  }

  static void title(String text) {
    if (kDebugMode) {
      print("");
      print("--------------- " +  text + "---------------");
    }
  }

  static void event(String main, String name) {
    if (kDebugMode) {
      print("");
      print("WEMON-EVENT -> [$main] " + name);
    }
  }

  static void state(BuildContext context, Object name) {
    if (kDebugMode) {
      List<String> bloc = context.widget.runtimeType.toString().replaceAll("BlocListener<", "").split(",");
      print("RURAL-STATE -> [${bloc[0]}] $name");
    }
  }

}
