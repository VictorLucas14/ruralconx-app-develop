import 'package:flutter/material.dart';
import 'package:ruralconx/utils/dimen.dart';

class BillItem extends StatelessWidget {

  final String left;
  final String right;
  final double size;
  final bool bold;

  const BillItem({Key? key,
      required this.left,
      required this.right,
      this.size = Dimen.TEXT_NORMAL,
      this.bold = false,
  }): super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(left, style: TextStyle(fontSize: size, fontWeight: bold? FontWeight.bold: FontWeight.normal)),
        const Flexible(
          child: Text(". . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . ",
            style: TextStyle(fontSize: Dimen.TEXT_NORMAL),
            maxLines: 1,
            overflow: TextOverflow.clip,
          ),
        ),
        Text(right, style: TextStyle(fontSize: size, fontWeight: bold? FontWeight.bold: FontWeight.normal))
      ],
    );
  }

}
