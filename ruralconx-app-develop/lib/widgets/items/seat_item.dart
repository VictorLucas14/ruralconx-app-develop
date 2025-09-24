import 'package:flutter/material.dart';
import 'package:ruralconx/domain/entities/seat.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/advisor.dart';
import 'package:ruralconx/widgets/image_viewer.dart';
import 'package:ruralconx/widgets/items/date_item.dart';

class SeatItem extends StatelessWidget {

  final Seat seat;
  final Function? onPressed;

  const SeatItem(
      {Key? key,
      required this.seat,
      this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(10, 5, 10, 5),
      child: Container(
        padding: const EdgeInsets.fromLTRB(5, 5, 10, 5),
        decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [
              BoxShadow(color: AppColors.shadow, spreadRadius: 0, blurRadius: 2),
            ],
            //border: Border.all(color: AppColors.grayLight)
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: onPressed as void Function()?,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        _image(),
                        const SizedBox(width: 10),
                        _info(),
                      ],
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.only(left: 5),
                    child: Icon(AppIcons.arrow_right, color: AppColors.black),
                  )
                ],
              ),
            ),
            if (seat.selectedDays != null && seat.selectedDays!.isNotEmpty) _line(),
            if (seat.selectedDays != null && seat.selectedDays!.isNotEmpty) _days(),
            if (seat.selectedDays != null && seat.selectedDays!.isNotEmpty && seat.discount != 0) _discount(),
          ],
        ),
      ),
    );
  }

  Widget _image() {
    return Stack(
      children: [
        ImageViewer(path: seat.image, width: 100, height: 100, radius: 10, fit: BoxFit.cover),
        Visibility(
          visible: seat.selectedDays!.isNotEmpty,
          child: Positioned(
              top: 5,
              left: 5,
              child: ClipRRect(
                  borderRadius: const BorderRadius.all(Radius.circular(100)),
                  child: Container(
                    width: 25,
                    height: 25,
                    color: AppColors.white,
                    child: Center(
                      child: Text(seat.selectedDays!.length.toString(), style: Styles.defaultNormal(AppColors.black)
                      ),
                    ),
                  )
              )
          ),
        )
      ],
    );
  }

  Widget _info() {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(seat.name!, style: Styles.defaultNormal(AppColors.black)),
          const SizedBox(height: 10),
          Text(seat.description!, style: Styles.defaultSmall(AppColors.grayDark), maxLines: 3, overflow: TextOverflow.ellipsis,),
        ],
      ),
    );
  }

  Widget _line() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 5),
      child: Container(
        height: 1,
        width: double.infinity,
        color: AppColors.grayLight,
      ),
    );
  }

  Widget _days() {
    return SizedBox(
      height: 75,
      child: ListView.builder(
          physics: const BouncingScrollPhysics(),
          shrinkWrap: true,
          itemCount: seat.selectedDays!.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (context, index) {
            return DateItem(
              date: seat.selectedDays![index],
              isAvailable: !seat.occupiedDays!.contains(seat.selectedDays![index]),
              isFirst: index == 0,
              isLast: index == seat.selectedDays!.length - 1,
            );
          }),
    );
  }

  Widget _discount() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 5, 0, 5),
      child: Advisor(icon: AppIcons.check, text: "${(seat.discount! * 100).toInt()}% de descuento aplicado", backgroundColor: AppColors.transparent),
    );
  }

}
