import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/widgets/image_viewer.dart';

class ImageItem extends StatelessWidget {

  final String image;

  const ImageItem(
      {Key? key,
      required this.image})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(children: [
      Container(height: double.infinity, color: AppColors.grayLight),
      const Center(child: CircularProgressIndicator()),
      ImageViewer(path: image, height: double.infinity),
    ]);
  }

}
