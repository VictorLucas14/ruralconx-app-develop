import 'package:flutter/cupertino.dart';
import 'package:ruralconx/domain/entities/event.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/constants.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/widgets/image_viewer.dart';
import 'package:intl/intl.dart';

class CourseItem extends StatelessWidget {

  final Event course;
  final Function? onPressed;

  const CourseItem({Key? key, required this.course, this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed as void Function()?,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Constants.navBarRadius),
          boxShadow: [
            BoxShadow(
              color: AppColors.black.withAlpha(50),
              blurRadius: 3,
              spreadRadius: 1,
              offset: Offset(1, 1),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(Constants.navBarRadius),
          child: Column(
            children: [
              _image(),
              _info()
            ],
          ),
        ),
      ),
    );
  }

  Widget _image() {
    return ImageViewer(
      path: course.images?[0],
      width: double.infinity,
      height: 100,
      fit: BoxFit.cover,
    );
  }

  Widget _info() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: AppColors.white,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        mainAxisSize: MainAxisSize.max,
        children: [
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(DateFormat('EEE, d MMM · HH:mm').format(course.date!.toDate()), style: const TextStyle(color: AppColors.grayDark, fontSize: Dimen.TEXT_NORMAL)),
              Row(
                children: [
                  const Icon(AppIcons.people, color: AppColors.grayDark),
                  const SizedBox(width: 5),
                  Text(course.members!.toString(), style: const TextStyle(color: AppColors.grayDark, fontSize: Dimen.TEXT_NORMAL)),
                ],
              ),
            ],
          ),
          SizedBox(height: 10),
          Text(course.name!, style: const TextStyle(color: AppColors.black, fontSize: Dimen.TEXT_NORMAL, fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Row(
            children: [
              const Icon(AppIcons.location, color: AppColors.grayDark),
              const SizedBox(width: 5),
              Text("${course.city}", style: const TextStyle(color: AppColors.grayDark, fontSize: Dimen.TEXT_SMALL)),
            ],
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }

}
