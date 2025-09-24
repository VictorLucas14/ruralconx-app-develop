import 'package:flutter/cupertino.dart';
import 'package:ruralconx/utils/colors.dart';

class CategoryItem extends StatelessWidget {

  final String title;
  final bool isActive;
  final Function? onPressed;

  const CategoryItem({Key? key, required this.title, required this.isActive, this.onPressed}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed as void Function()?,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            Text(title, style: TextStyle(color: isActive? AppColors.black: AppColors.gray)),
            if (isActive)
              Container(
                margin: const EdgeInsets.symmetric(vertical: 5),
                height: 3,
                width: 22,
                decoration: BoxDecoration(
                  color: AppColors.blue,
                  borderRadius: BorderRadius.circular(10)
                ),
              )
          ],
        ),
      ),
    );
  }

}
