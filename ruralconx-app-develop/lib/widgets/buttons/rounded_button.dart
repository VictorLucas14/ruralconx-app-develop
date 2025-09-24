import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/styles.dart';

class RoundedButton extends StatelessWidget {

  final String text;
  final Color color;
  final Function? onPressed;
  final Color textColor;
  final bool stroke;

  const RoundedButton({
    Key? key,
    required this.text,
    required this.color,
    required this.onPressed,
    this.textColor = AppColors.white,
    this.stroke = false
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: stroke
        ? OutlinedButton.styleFrom(
          shape: const StadiumBorder(),
          backgroundColor: color,
          elevation: 0,
          side: BorderSide(color: textColor, width: 1.5)
          )
        : ElevatedButton.styleFrom(
          shape: const StadiumBorder(),
          backgroundColor: color,
          elevation: 0,
        ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        child: Text(text, style: Styles.defaultNormal(textColor)),
      ),
      onPressed: onPressed as void Function()?,
    );
  }

}