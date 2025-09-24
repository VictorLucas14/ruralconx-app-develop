import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LongButton extends StatelessWidget {

  final String text;
  final IconData? icon;
  final double stroke;
  final Color? primaryColor;
  final Color? secondaryColor;
  final Function? onPressed;
  final Widget? onExpandedButton;

  const LongButton({
    Key? key,
    required this.text,
    this.icon,
    this.onExpandedButton,
    this.primaryColor,
    this.onPressed,
    this.secondaryColor,
    this.stroke = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: _button()
    );
  }

  Widget _button() {
    return GestureDetector(
      onTap: onPressed as void Function()?,
      child: Container(
        color: primaryColor,
        child: Container(
          height: 40,
          decoration: (stroke > 0)
              ? BoxDecoration(
                border: Border.all(color: secondaryColor!, width: stroke),
                borderRadius: BorderRadius.all(Radius.circular(50))
              ): null,
          child: _elements(),
        ),
      ),
    );
  }

  Widget _elements() {
    return Stack(
      children: [
        if (icon != null)
          _icon(),
        _text()
      ],
    );
  }

  Widget _icon() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.only(left: 20),
        child: Icon(
          icon,
          color: secondaryColor,
          size: 24,
        ),
      ),
    );
  }

  Widget _text() {
    return Align(
      alignment: Alignment.center,
      child: Text(
          (onExpandedButton == null) ? text : '           ' + text,
        textAlign: TextAlign.center,
        style: TextStyle(color: secondaryColor),
      ),
    );
  }

}