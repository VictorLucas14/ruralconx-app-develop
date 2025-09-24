import 'package:flutter/material.dart';
import 'package:ruralconx/domain/entities/service.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/dimen.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/widgets/image_viewer.dart';
import 'package:ruralconx/widgets/type_test.dart';

class ServiceDialog extends StatefulWidget {

  final Service? service;
  final Function? onAmountUpdated;

  const ServiceDialog({Key? key, this.service, this.onAmountUpdated}): super(key: key);

  @override
  State<StatefulWidget> createState() => _ServiceDialogState();

}

class _ServiceDialogState extends State<ServiceDialog> {

  int? _amount;

  @override
  void initState() {
    super.initState();
    _amount = widget.service!.amount;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
      ),
      child: _options(),
    );
  }

  Widget _options() {
    return Container(
      height: 500,
      color: AppColors.white,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _image(),
              _title(),
              _description(),
            ],
          ),
          _buttons(),
        ],
      ),
    );
  }

  Widget _image() {
    return Stack(
      children: [
        Container(
          color: AppColors.grayLight,
          child: ImageViewer(path: widget.service!.image, height: 125, width: double.infinity,),
        ),
        /*Positioned(
            top: 15,
            right: 15,
            child: ClipRRect(
                borderRadius: const BorderRadius.all(Radius.circular(100)),
                child: Container(
                  width: 40,
                  height: 40,
                  color: AppColors.white,
                  child: Icon(AppIcons.close),
                  ),
                )
            )*/
      ],
    );
  }

  Widget _title() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(widget.service!.title!, style: const TextStyle(fontSize: Dimen.TEXT_LARGE, fontWeight: FontWeight.bold)),
          TypeText(text: "${widget.service!.price}€", textColor: AppColors.black, backgroundColor: AppColors.grayLight),
        ],
      ),
    );
  }

  Widget _description() {
    return Container(
      height: 125,
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Scrollbar(
          child: SingleChildScrollView(child: Text(widget.service!.description!, style: const TextStyle(fontSize: Dimen.TEXT_NORMAL))),
          thumbVisibility: true
      ),
    );
  }

  Widget _buttons() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          FloatingActionButton.small(
              backgroundColor: AppColors.white,
              child: const Icon(AppIcons.minus, color: AppColors.blue),
              shape: RoundedRectangleBorder(side: const BorderSide(width: 2, color: AppColors.blue), borderRadius: BorderRadius.circular(100)),
              elevation: 0,
              onPressed: () {
                if (_amount! > 0) {
                  setState(() {
                    _amount = (_amount! - 1);
                  });
                  widget.onAmountUpdated!(_amount);
                }
              }
          ),
          SizedBox(
              width: 40,
              child: Text(_amount.toString(), textAlign: TextAlign.center, style: const TextStyle(fontSize: Dimen.TEXT_EXTRA_LARGE, fontWeight: FontWeight.bold))
          ),
          FloatingActionButton.small(
              backgroundColor: AppColors.white,
              child: const Icon(AppIcons.add, color: AppColors.blue,),
              shape: RoundedRectangleBorder(side: const BorderSide(width: 2, color: AppColors.blue), borderRadius: BorderRadius.circular(100)),
              elevation: 0,
              onPressed: () {
                setState(() {
                  _amount = (_amount! + 1);
                });
                widget.onAmountUpdated!(_amount);
              }
          ),
        ],
      ),
    );
  }

}