import 'package:flutter/material.dart';
import 'package:ruralconx/presentation/widgets/items/selector_item.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';

class SelectorDialog {

  late BuildContext _context;
  late String _title;
  String? _currentLocation;
  late List<String> _list;
  double? _height;
  Function? _onEditedLocation;

  SelectorDialog(BuildContext context, String title, String? currentValue, List<String> list, double height, {Function? onComplete}) {
    _context = context;
    _title = title;
    _currentLocation = currentValue;
    _list = list;
    _height = height;
    _onEditedLocation = onComplete;
  }

  void show() {
    showDialog(
        context: _context,
        builder: (context) {
          return StatefulBuilder(builder: (context, setState) {
            return AlertDialog(
              insetPadding:  const EdgeInsets.symmetric(horizontal: 20),
              titlePadding: EdgeInsets.zero,
              contentPadding: EdgeInsets.zero,

              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

              title: _titleView(),

              content: SizedBox(
                width: MediaQuery.of(context).size.width,
                height: _height,
                child: Column(
                  children: [
                    _listView(context, setState),
                    _button(context)
                  ],
                ),
              ),
            );
          });
        });
  }

  Widget _titleView() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Text(
            _title,
            textAlign: TextAlign.left,
            style: Styles.defaultLarge(AppColors.blue)
        ),
      ),
    );
  }

  Widget _listView(BuildContext context, Function setState) {
    return Container(
      width: MediaQuery.of(context).size.width,
      height: _height! - 75,
      child: ListView.builder(
        itemCount: _list.length,
        itemBuilder: (BuildContext context, int index) {
          return LocationItem(name: _list[index], isSelected: _currentLocation == _list[index], onPressed: () {
            setState((){
              _currentLocation = _list[index];
            });
          });
        },),
    );
  }

  Widget _button(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 15),
      child: RoundedButton(
          text: "Aceptar",
          color: AppColors.blue,
          onPressed: () {
            _onEditedLocation!(_currentLocation);
            Navigator.pop(context);
          }),
    );
  }

}
