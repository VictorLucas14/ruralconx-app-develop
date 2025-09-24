import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/styles.dart';

class LocationItem extends StatelessWidget {

  final String name;
  final bool isSelected;
  final Function? onPressed;

  const LocationItem({Key? key,
    required this.name,
    this.isSelected = false,
    this.onPressed
  }): super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Row(
        children: [
          Expanded(
              flex: 1,
              child: Container(
                height: 35,
                child: Icon(AppIcons.circle, color: (isSelected) ? AppColors.blue : AppColors.grayLight),
              )),
          Expanded(
            flex: 2,
            child: Text(
              name,
              textAlign: TextAlign.left,
              style: Styles.defaultNormal(AppColors.grayDark),
            ),
          )
        ],
      ),
      onTap: onPressed as void Function()?,
    );
  }

}