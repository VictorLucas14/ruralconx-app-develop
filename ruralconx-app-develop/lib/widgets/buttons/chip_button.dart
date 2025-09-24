import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';

class ChipButton extends StatefulWidget {
  final IconData icon;
  final String title;
  final bool isSelected;
  final Function? onPressed;

  const ChipButton(
      {Key? key,
      required this.icon,
      required this.title,
      required this.isSelected,
      this.onPressed})
      : super(key: key);

  @override
  State createState() => _ChipButtonState();
}

class _ChipButtonState extends State<ChipButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Chip(
          label: Text(widget.title,
              style: TextStyle(
                  color: widget.isSelected ? AppColors.white : AppColors.gray)),
          avatar: Icon(widget.icon,
              color: widget.isSelected ? AppColors.white : AppColors.gray),
          backgroundColor: widget.isSelected ? AppColors.blue : AppColors.white,
          padding: const EdgeInsets.symmetric(horizontal: 5)),
      onTap: () => widget.onPressed!(),
    );
  }
}
