import 'package:flutter/cupertino.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:intl/intl.dart';

class DateRangeButton extends StatelessWidget {

  final String title;
  final DateTime date;
  final Function? onPressed;

  const DateRangeButton(this.title, this.date, {Key? key, this.onPressed}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            _icon(),
            Padding(
              padding: const EdgeInsets.only(right: 20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _title(),
                  const SizedBox(height: 5),
                  _date()
                ],
              ),
            )
          ],
        ),
      ),
      onTap: onPressed as void Function()?,
    );
  }

  Widget _icon() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Icon(AppIcons.calendar, color: AppColors.grayDark),
    );
  }

  Widget _title() {
    return Text(title, style: const TextStyle(
      color: AppColors.grayDark,
      fontWeight: FontWeight.bold
    ));
  }

  Widget _date() {
    if (date != null) {
      return Text(DateFormat('dd/MM/yyyy').format(date));
    }
    return const Text("dd/mm/yyyy");
  }

}
