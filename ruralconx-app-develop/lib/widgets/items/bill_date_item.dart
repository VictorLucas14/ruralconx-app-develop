import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:intl/intl.dart';

class BillDateItem extends StatelessWidget {

  final DateTime date;

  const BillDateItem({Key? key,
      required this.date
  }): super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 5, 10, 5),
      child: Stack(
        children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
              decoration: BoxDecoration(
                color: AppColors.grayLight,
                borderRadius: BorderRadius.circular(10),
            ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(date != null? DateFormat('MMM').format(date): "", style: const TextStyle(color: AppColors.black)),
                  const SizedBox(height: 5),
                  Text(date != null? DateFormat('dd').format(date): "", style: const TextStyle(fontSize: Dimen.TEXT_LARGE, color: AppColors.black))],
              ),
            ),
          ],
      )
    );
  }

}
