import 'package:flutter/cupertino.dart';
import 'package:ruralconx/domain/entities/review.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/constants.dart';
import 'package:ruralconx/widgets/image_viewer.dart';
import 'package:ruralconx/widgets/stars.dart';

class ReviewItem extends StatelessWidget {
  final Review review;

  const ReviewItem(
      {Key? key,
      required this.review})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          children: [
            Row(
              children: [
                _image(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _name(),
                    _stars()
                  ],
                )
              ],
            ),
            _comment()
          ],
        ),
      ),
    );
  }

  Widget _image() {
    return const ImageViewer(
      path: Constants.defaultUser,
      width: 35,
      height: 35,
      radius: 18,
      fit: BoxFit.cover,
    );
  }

  Widget _name() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Text(review.name),
    );
  }

  Widget _stars() {
    return Row(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Stars(value: review.value, showText: false),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Text(review.date, style: const TextStyle(color: AppColors.gray)),
        )
      ],
    );
  }

  Widget _comment() {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 20),
      child: Text(review.comment),
    );
  }

}
