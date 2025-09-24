import 'package:flutter/cupertino.dart';
import 'package:ruralconx/utils/colors.dart';

class DatePackageButton extends StatelessWidget {

  final String title;
  final bool isSelected;
  final Function? onPressed;

  const DatePackageButton(this.title, this.isSelected, {Key? key, this.onPressed}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        decoration: BoxDecoration(
          color: isSelected? AppColors.primary: AppColors.background,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: _title(),
        ),
      ),
      onTap: onPressed as void Function()?,
    );
  }

  Widget _title() {
    return Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: isSelected? AppColors.white: AppColors.black,
        )
    );
  }

}
