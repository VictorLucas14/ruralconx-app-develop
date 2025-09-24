import 'package:flutter/material.dart';
import 'package:ruralconx/domain/entities/space.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/constants.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/widgets/image_viewer.dart';

class FeaturedItem extends StatelessWidget {

  final Space space;
  final bool isLast;
  final bool showRate;
  final Function? onPressed;
  final Function? onClosed;

  const FeaturedItem(
      {Key? key,
      required this.space,
      this.showRate = true,
      this.isLast = false,
      this.onPressed,
      this.onClosed}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 10, isLast? 20: 0, 10),
      child: Container(
        width: 200,
        height: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.transparent,
          borderRadius: BorderRadius.circular(Constants.navBarRadius),
          boxShadow: const [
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
  }
}
