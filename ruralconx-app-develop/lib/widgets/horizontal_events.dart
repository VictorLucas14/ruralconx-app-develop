import 'package:flutter/material.dart';
import 'package:ruralconx/domain/entities/event.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import '../presentation/pages/events/event_item.dart';

class HorizontalEvents extends StatefulWidget {

  final String title;
  final List<Event>? list;
  final double width;
  final double height;
  final bool allowMore;
  final Function? onEventPressed;
  final Function? onMorePressed;

  const HorizontalEvents({
    Key? key,
    required this.title,
    required this.list,
    this.width = 300,
    this.height = 250,
    this.allowMore = true,
    this.onEventPressed,
    this.onMorePressed
}) : super(key: key);

  @override
  State<HorizontalEvents> createState() => _HorizontalEventsState();
}

class _HorizontalEventsState extends State<HorizontalEvents> {

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 5),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(widget.title, style: const TextStyle(color: AppColors.black, fontSize: Dimen.TEXT_NORMAL, fontWeight: FontWeight.bold)),
              Visibility(
                visible: widget.allowMore,
                child: GestureDetector(
                  onTap: widget.onMorePressed as void Function()?,
                  child: const Text("Ver todo", style: TextStyle(color: AppColors.blue, fontSize: Dimen.TEXT_NORMAL, fontWeight: FontWeight.bold)),
                ),
              )
            ],
          ),
        ),
        SizedBox(
          height: widget.height,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: widget.list!.length,
            itemBuilder: (context, index) {
              return SizedBox(
                width: widget.width,
                child: EventItem(
                    event: widget.list![index],
                    onPressed: () {
                      widget.onEventPressed!(widget.list![index]);
                    }),
              );
            },
          ),
        ),
      ],
    );
  }

}