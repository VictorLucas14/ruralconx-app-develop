import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';

class PageIndicator extends StatefulWidget {

  final int length;
  final int selected;
  final double size;
  final Color disableColor;
  final Color enableColor;

  const PageIndicator(
      {Key? key,
      required this.length,
      required this.selected,
      this.size = 8,
      this.disableColor = AppColors.gray,
      this.enableColor = AppColors.blue})
      : super(key: key);

  @override
  State<StatefulWidget> createState() => _PageIndicatorState();

}

class _PageIndicatorState extends State<PageIndicator> {

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.size,
      child: Center(
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(),
          itemCount: widget.length,
          itemBuilder: (context, index) {
            return _dot(widget.selected == index);
        },
        ),
      ),
    );
  }

  Widget _dot(bool isEnable) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
            color: isEnable? widget.enableColor: widget.disableColor,
            shape: BoxShape.circle
        ),
      ),
    );
  }

}
