import 'package:flutter/material.dart';

class AppGradients {

  static BoxDecoration background() {
    return const BoxDecoration(
        gradient: LinearGradient(
            colors: [
              Color(0x80f8f0e5),
              Color(0x80d0e9fc),
            ],
            begin: FractionalOffset(0, 1),
            end: FractionalOffset(1, 0),
            stops: [0.0, 1.0],
            tileMode: TileMode.clamp));
  }

}