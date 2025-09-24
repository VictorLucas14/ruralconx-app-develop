import 'package:flutter/cupertino.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/styles.dart';

class TypeText extends StatelessWidget {

  final String? text;
  final double padding;
  final Color textColor;
  final Color backgroundColor;

  const TypeText(
      {Key? key,
      required this.text,
      this.padding = 5,
      this.textColor = AppColors.black,
      this.backgroundColor = AppColors.grayLight})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(5)),
        child: Container(
          color: backgroundColor,
          padding: EdgeInsets.all(padding),
          child: Text(text!, style: Styles.defaultNormalBold(textColor))
        )
    );
  }
}
