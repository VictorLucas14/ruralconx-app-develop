import 'package:flutter/material.dart';
import 'package:ruralconx/domain/entities/service.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/widgets/image_viewer.dart';

class OfferItem extends StatefulWidget {

  final Service offer;
  final bool useIcon;
  final Function? onPressed;

  const OfferItem(
      {Key? key,
      required this.offer,
      this.useIcon = false,
      this.onPressed,})
      : super(key: key);

  @override
  State<StatefulWidget> createState() => _OfferItemState();

}

class _OfferItemState extends State<OfferItem> {

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onPressed as void Function()?,
      child: Container(
        color: AppColors.transparent,
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Stack(
          children: [
            Row(
              children: [
                widget.useIcon ? Icon(widget.offer.icon) : ImageViewer(path: widget.offer.image, radius: 20),
                const SizedBox(width: 10),
                Flexible(child: Text(widget.offer.title!, style: const TextStyle(color: AppColors.black, fontSize: Dimen.TEXT_NORMAL))),
              ],
            ),
            Visibility(
              visible: widget.offer.amount! > 0,
              child: Positioned(
                  top: 10,
                  right: 0,
                  child: Text("x${widget.offer.amount}", style: const TextStyle(color: AppColors.black, fontSize: Dimen.TEXT_NORMAL, fontWeight: FontWeight.bold))
              ),
            )
          ],
        ),
      ),
    );
  }

}
