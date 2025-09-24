import 'package:flutter/material.dart';
import 'colors.dart';

class Toast {

  static DateTime? lastSnackBar;

  static void warning(BuildContext context, String text) {
    if (_showMessage()) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text), elevation: 10, backgroundColor: AppColors.orange));
    }
  }

  static void error(BuildContext context, String text) {
    if (_showMessage()) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text), elevation: 10, backgroundColor: AppColors.red));
    }
  }

  static void success(BuildContext context, String text) {
    if (_showMessage()) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text), elevation: 10, backgroundColor: AppColors.blue));
    }
  }

  static void action(BuildContext context, String text, String label, Function onPressed) {
    if (_showMessage()) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text(text),
        elevation: 10,
        backgroundColor: AppColors.blue,
        action: SnackBarAction(
          onPressed: onPressed as void Function(),
          label: label,
          textColor: AppColors.white,
        ),
      ));
    }
  }

  static bool _showMessage() {
    if (lastSnackBar == null) {
      lastSnackBar = DateTime.now();
      return true;
    }
    else if (DateTime.now().difference(lastSnackBar!).inSeconds >= 5) {
      lastSnackBar = DateTime.now();
      return true;
    }
    else {
      return false;
    }
  }

}