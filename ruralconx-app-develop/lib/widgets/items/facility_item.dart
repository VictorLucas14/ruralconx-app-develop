import 'package:flutter/cupertino.dart';
import 'package:ruralconx/domain/entities/facility.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/styles.dart';

class FacilityItem extends StatelessWidget {

  final Facility? facility;
  final bool isFirst;
  final bool isLast;
  final Color color;

  const FacilityItem(
      {Key? key,
      required this.facility,
      required this.isFirst,
      required this.isLast,
      this.color = AppColors.grayDark})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
        padding: isFirst
            ? const EdgeInsets.only(left: 20, right: 2.5)
            : isLast
                ? const EdgeInsets.only(left: 2.5, right: 20)
                : const EdgeInsets.symmetric(horizontal: 2.5),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: color, width: 1),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(
            children: [_icon(), const SizedBox(width: 5), _text()],
          ),
        ));
  }

  Widget _icon() {
    return Icon(facility!.icon, size: 20, color: color);
  }

  Widget _text() {
    return Text(facility!.name, style: Styles.defaultSmall(color));
  }
}
