import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:intl/intl.dart';

class DateItem extends StatelessWidget {

  final DateTime date;
  final bool isFirst;
  final bool isLast;
  final bool isAvailable;
  final Function? onPressed;

  const DateItem(
      {Key? key,
      required this.date,
      required this.isAvailable,
      this.isFirst = false,
      this.isLast = false,
      this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    if (isAvailable == null) {
      backgroundColor = AppColors.grayLight;
    }
    else if (isAvailable) {
      backgroundColor = AppColors.grayLight;
    }
    else {
      backgroundColor = AppColors.red;
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(5, 0, 5, 5),
      child: GestureDetector(
        onTap: onPressed as void Function()?,
        child: Stack(
          children: [
              Container(
              width: 60,
              decoration: BoxDecoration(
                  color: backgroundColor,
                  borderRadius: BorderRadius.circular(15),
              ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(date != null? DateFormat('MMM').format(date): "", style: const TextStyle(color: AppColors.black)),
                    const SizedBox(height: 5),
                    Text(date != null? DateFormat('dd').format(date): "", style: const TextStyle(fontSize: Dimen.TEXT_LARGE, color: AppColors.black))],
                ),
              ),
            ],
        ),
      )
    );
  }

}
