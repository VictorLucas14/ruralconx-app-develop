import 'package:flutter/material.dart';
import 'package:ruralconx/utils/dimen.dart';

class RangeItem extends StatelessWidget {

  final String left;
  final String right;

  const RangeItem(
      {Key? key,
      required this.left,
      required this.right,})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(left, style: const TextStyle(fontSize: Dimen.TEXT_NORMAL)),
        const Flexible(
          child: Text(" . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ",
            style: TextStyle(fontSize: Dimen.TEXT_NORMAL),
            maxLines: 1,
            overflow: TextOverflow.clip,
          ),
        ),
        Text(right, style: const TextStyle(fontSize: Dimen.TEXT_NORMAL))
      ],
    );
  }

}
