import 'package:flutter/cupertino.dart';
import 'package:ruralconx/domain/entities/booking.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:intl/intl.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/parser.dart';

class BookingItem extends StatelessWidget {

  final Booking booking;
  final bool showMonth;
  final Function? onPressed;

  const BookingItem({Key? key, required this.booking, this.showMonth = false, this.onPressed}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Visibility(visible: showMonth, child: _month()),
        GestureDetector(
          child: SizedBox(
            height: 70,
            width: double.infinity,
            child: Row(
              children: [
                _dateOfWeek(),
                _card()
              ],
            ),
          ),
          onTap: onPressed as void Function()?,
        ),
      ],
    );
  }

  Widget _month() {
    return Padding(
      padding: const EdgeInsets.only(top: 10, bottom: 10),
      child: Text(DateFormat('MMMM').format(Parser.getDateTime(booking.reservationDate!))),
    );
  }

  Widget _dateOfWeek() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(DateFormat('EEEE').format(Parser.getDateTime(booking.reservationDate!)).substring(0, 3), style: const TextStyle(fontSize: Dimen.TEXT_SMALL)),
        Text(booking.reservationDate!.split("/")[0], style: const TextStyle(fontSize: Dimen.TEXT_LARGE)),
      ],
    );
  }

  Widget _dateOfMonth() {
    return Container(
      width: 35,
      margin: const EdgeInsets.only(left: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(booking.reservationDate!.split("/")[0], style: const TextStyle(fontSize: Dimen.TEXT_LARGE),),
          Text(DateFormat('MMM').format(Parser.getDateTime(booking.reservationDate!))),
        ],
      ),
    );
  }

  Widget _card() {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.fromLTRB(20, 5, 0, 5),
        decoration: BoxDecoration(
          color: AppColors.grayLight.withAlpha(100),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [_info(), /*_icon()*/]),
        ),
      ),
    );
  }

  Widget _info() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(booking.spaceName!),
        const Text("08:00 - 17:00", style: TextStyle(fontStyle: FontStyle.italic)),
      ],
    );
  }

  Widget _icon() {
    return Row(
      children: const [
        Padding(
          padding: EdgeInsets.only(left: 10),
          child: Icon(AppIcons.coffee),
        ),
        Padding(
          padding: EdgeInsets.only(left: 10),
          child: Icon(AppIcons.food),
        ),
      ],
    );
  }

}
