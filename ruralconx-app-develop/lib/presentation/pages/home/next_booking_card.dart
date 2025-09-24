import 'package:flutter/material.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/constants.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/widgets/image_viewer.dart';

class NextBookingCard extends StatelessWidget {

  final Booking booking;
  final Function? onPressed;

  const NextBookingCard({Key? key, required this.booking, this.onPressed}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _title(),
        SizedBox(height: 10),
        Container(
          height: 80,
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(15),
            boxShadow: const [
              BoxShadow(color: AppColors.shadow, spreadRadius: 0, blurRadius: 10),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: GestureDetector(
              onTap: onPressed as void Function()?,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _spaceName(),
                      _date()
                    ],
                  ),
                  _image()
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _title() {
    return Text("Siguiente reserva", style: TextStyle(color: AppColors.black, fontSize: Dimen.TEXT_NORMAL));
  }

  Widget _spaceName() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20,15,10,10),
      child: Text(booking.spaceName!, style: TextStyle(color: AppColors.black, fontSize: Dimen.TEXT_NORMAL, fontWeight: FontWeight.bold)),
    );
  }

  Widget _date() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20,0,10,0),
      child: Text(booking.reservationDate!, style: TextStyle(color: AppColors.black, fontSize: Dimen.TEXT_NORMAL)),
    );
  }

  Widget _image() {
    return Padding(
      padding: const EdgeInsets.only(right: 20),
      child: ImageViewer(
        path: booking.spaceImage,
        width: 50.0,
        height: 50.0,
        radius: 25,
        fit: BoxFit.cover,
      ),
    );
  }

  /*Widget _image() {
    return Expanded(
      child: Stack(
        children: [
          const ImageViewer(
            path: Constants.defaultSpace,
            width: double.infinity,
            height: double.infinity,
            fit: BoxFit.cover,
          ),
          Visibility(
            visible: onClosed != null,
            child: Positioned(
                top: 10,
                right: 0,
                child: RawMaterialButton(
                  onPressed: onClosed as void Function()?,
                  fillColor: Colors.white,
                  child: const Icon(AppIcons.close),
                  padding: const EdgeInsets.all(5),
                  shape: const CircleBorder(),
                )),
          )
        ],
      ),
    );
  }

  Widget _info() {
    return Expanded(
        child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      width: double.infinity,
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        mainAxisSize: MainAxisSize.max,
        children: [
          Text(space.name!,
              style: const TextStyle(
                  fontSize: Dimen.TEXT_NORMAL, fontWeight: FontWeight.bold)),
          Row(
            children: [
              const Icon(AppIcons.location, color: AppColors.gray),
              const SizedBox(width: 5),
              Expanded(
                child: Text(space.city!,
                    style: const TextStyle(
                        fontSize: Dimen.TEXT_SMALL, color: AppColors.gray)),
              ),
            ],
          ),
          Visibility(
            visible: showRate,
            child: Row(
              children: [
                const Icon(AppIcons.star, color: AppColors.yellow),
                const SizedBox(width: 5),
                Text((space.rate! / 10).toString(),
                    style: const TextStyle(fontSize: Dimen.TEXT_SMALL)),
              ],
            ),
          )
        ],
      ),
    ));
  }*/

}
