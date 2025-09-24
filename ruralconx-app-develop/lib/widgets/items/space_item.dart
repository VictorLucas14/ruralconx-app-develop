import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/constants.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/widgets/image_viewer.dart';

class SpaceItem extends StatelessWidget {

  final String name;
  final String image;
  final String location;
  final int? rate;
  final String? booking;
  final Function? onPressed;
  final Function? onClosed;

  const SpaceItem(
      {Key? key,
      required this.name,
      required this.image,
      required this.location,
      this.rate,
      this.booking,
      this.onPressed,
      this.onClosed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      child: Container(
        decoration: const BoxDecoration(
          color: AppColors.transparent,
          borderRadius: BorderRadius.only(
              topRight: Radius.circular(Constants.navBarRadius),
              topLeft: Radius.circular(Constants.navBarRadius)),
          boxShadow: [
            BoxShadow(color: AppColors.shadow, spreadRadius: 0, blurRadius: 10),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(Constants.navBarRadius),
          child: GestureDetector(
            child: Column(
              children: [_image(), _info()],
            ),
            onTap: onPressed as void Function()?,
          ),
        ),
      ),
    );
  }

  Widget _image() {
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
          Text(name,
              style: const TextStyle(
                  fontSize: Dimen.TEXT_NORMAL, fontWeight: FontWeight.bold)),
          Row(
            children: [
              const Icon(AppIcons.location, color: AppColors.gray),
              const SizedBox(width: 5),
              Text(location,
                  style: const TextStyle(
                      fontSize: Dimen.TEXT_SMALL, color: AppColors.gray)),
            ],
          ),
          booking == null
              ? Row(
                  children: [
                    const Icon(AppIcons.star, color: AppColors.yellow),
                    const SizedBox(width: 5),
                    Text((rate! / 10).toString(),
                        style: const TextStyle(fontSize: Dimen.TEXT_SMALL)),
                  ],
                )
              : Row(
                  children: [
                    const Icon(AppIcons.booking, color: AppColors.black),
                    const SizedBox(width: 5),
                    Text(booking!,
                        style: const TextStyle(fontSize: Dimen.TEXT_SMALL)),
                  ],
                )
        ],
      ),
    ));
  }
}
