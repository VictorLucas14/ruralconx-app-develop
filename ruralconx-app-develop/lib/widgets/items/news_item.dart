import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/constants.dart';

class NewsItem extends StatelessWidget {

  final String image;
  final Function? onPressed;

  const NewsItem({Key? key, required this.image, this.onPressed}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Container(
        width: double.infinity,
        height: 150,
        decoration: BoxDecoration(
            color: AppColors.grayLight,
            borderRadius: BorderRadius.circular(Constants.navBarRadius),
            image:
                DecorationImage(fit: BoxFit.cover, image: NetworkImage(image))),
        child: DecoratedBox(
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Constants.navBarRadius),
              gradient: LinearGradient(colors: [
                AppColors.blue.withOpacity(0),
                AppColors.green.withOpacity(0)
              ])),
        ),
      ),
    );
  }

}
