import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';

import 'half_filled_icon.dart';

class Stars extends StatefulWidget {

  final double? value;
  final bool showText;
  final Function? onPressed;

  const Stars({Key? key, required this.value, this.showText = true, this.onPressed})
      : super(key: key);

  @override
  State createState() => _StarsState();
}

class _StarsState extends State<Stars> {
  @override
  Widget build(BuildContext context) {
    if (widget.value! > 4.5) {
      // 5 Stars
      return Row(
        children: [
          _fullStar(),
          _fullStar(),
          _fullStar(),
          _fullStar(),
          _fullStar(),
          Visibility(visible: widget.showText, child: _media())
        ],
      );
    } else if (widget.value! > 4.0) {
      // 4.5 Stars
      return Row(
        children: [
          _fullStar(),
          _fullStar(),
          _fullStar(),
          _fullStar(),
          _halfStar(),
          Visibility(visible: widget.showText, child: _media())
        ],
      );
    } else if (widget.value! > 3.5) {
      // 4 Stars
      return Row(
        children: [
          _fullStar(),
          _fullStar(),
          _fullStar(),
          _fullStar(),
          _emptyStar(),
          Visibility(visible: widget.showText, child: _media())
        ],
      );
    } else if (widget.value! > 3.0) {
      // 3.5 Stars
      return Row(
        children: [
          _fullStar(),
          _fullStar(),
          _fullStar(),
          _halfStar(),
          _emptyStar(),
          Visibility(visible: widget.showText, child: _media())
        ],
      );
    } else if (widget.value! > 2.5) {
      // 3 Stars
      return Row(
        children: [
          _fullStar(),
          _fullStar(),
          _fullStar(),
          _emptyStar(),
          _emptyStar(),
          Visibility(visible: widget.showText, child: _media())
        ],
      );
    } else if (widget.value! > 2.0) {
      // 2.5 Stars
      return Row(
        children: [
          _fullStar(),
          _fullStar(),
          _halfStar(),
          _emptyStar(),
          _emptyStar(),
          Visibility(visible: widget.showText, child: _media())
        ],
      );
    } else if (widget.value! > 1.5) {
      // 2 Stars
      return Row(
        children: [
          _fullStar(),
          _fullStar(),
          _emptyStar(),
          _emptyStar(),
          _emptyStar(),
          Visibility(visible: widget.showText, child: _media())
        ],
      );
    } else if (widget.value! > 1.0) {
      // 1.5 Stars
      return Row(
        children: [
          _fullStar(),
          _halfStar(),
          _emptyStar(),
          _emptyStar(),
          _emptyStar(),
          Visibility(visible: widget.showText, child: _media())
        ],
      );
    } else if (widget.value! > 0.5) {
      // 1 Stars
      return Row(
        children: [
          _fullStar(),
          _emptyStar(),
          _emptyStar(),
          _emptyStar(),
          _emptyStar(),
          Visibility(visible: widget.showText, child: _media())
        ],
      );
    } else if (widget.value! > 0) {
      // 0.5 Stars
      return Row(
        children: [
          _halfStar(),
          _emptyStar(),
          _emptyStar(),
          _emptyStar(),
          _emptyStar(),
          Visibility(visible: widget.showText, child: _media())
        ],
      );
    } else {
      // 0 Stars
      return Row(
        children: [
          _emptyStar(),
          _emptyStar(),
          _emptyStar(),
          _emptyStar(),
          _emptyStar(),
          Visibility(visible: widget.showText, child: _media())
        ],
      );
    }
  }

  Widget _emptyStar() {
    return const Icon(AppIcons.star, size: 20, color: AppColors.grayLight);
  }

  Widget _halfStar() {
    return const HalfFilledIcon(icon: Icons.star, mainColor: AppColors.yellow, backColor: AppColors.grayLight);
  }

  Widget _fullStar() {
    return const Icon(AppIcons.star, size: 20, color: AppColors.yellow);
  }

  Widget _media() {
    return Padding(
      padding: const EdgeInsets.only(left: 5),
      child: Text("(${widget.value})", style: const TextStyle(color: AppColors.gray)),
    );
  }

}
