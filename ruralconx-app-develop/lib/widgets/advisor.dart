import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';

class Advisor extends StatefulWidget {

  final String? text;
  final IconData icon;
  final Color textColor;
  final Color backgroundColor;

  const Advisor({
    Key? key,
    required this.text,
    this.icon = AppIcons.warning,
    this.textColor = AppColors.black,
    this.backgroundColor = AppColors.blue
  }): super(key: key);

  @override
  State<StatefulWidget> createState() => _AdvisorState();

}

class _AdvisorState extends State<Advisor> {

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: widget.backgroundColor,
        borderRadius: const BorderRadius.all(Radius.circular(10)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        child: Row(
          children: [
            Icon(widget.icon),
            const SizedBox(width: 10),
            Flexible(child: Text(widget.text!, style: TextStyle(color: widget.textColor))),
          ],
        ),
      ),
    );
  }

}
