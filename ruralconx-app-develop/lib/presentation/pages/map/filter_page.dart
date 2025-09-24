import 'package:flutter/material.dart';
import 'package:ruralconx/data/datasource/local/facilities_database.dart';
import 'package:ruralconx/domain/entities/facility.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/styles.dart';

/// ----------------------------------------------------------------------------
/// BUILDER
/// ----------------------------------------------------------------------------

class FilterPage extends StatefulWidget {

  const FilterPage({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => FilterPageState();
}

class FilterPageState extends State<FilterPage> {

  DraggableScrollableController? _draggableController;
  RangeValues _priceRange = const RangeValues(2, 8);
  late List<int> _selected;

  @override
  initState() {
    super.initState();
    _draggableController = DraggableScrollableController();
    _selected = [];
  }

  @override
  void dispose() {
    super.dispose();
    _draggableController!.dispose();
  }

  void open() {
    _draggableController!.animateTo(
      0.5,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  void close() {
    _draggableController!.animateTo(
      0,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

/// ----------------------------------------------------------------------------
/// LISTENER
/// ----------------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return screen();
  }

/// ----------------------------------------------------------------------------
/// VIEW
/// ----------------------------------------------------------------------------

  Widget screen() {
    return DraggableScrollableSheet(
        initialChildSize: 0,
        minChildSize: 0,
        maxChildSize: 0.75,
        snap: true,
        controller: _draggableController,
        builder: (context, scrollController) {
          return _content(scrollController);
        });
  }

  Widget _content(ScrollController scrollController) {
    return Container(
      decoration: const BoxDecoration(
          color: AppColors.white,
          boxShadow: [
            BoxShadow(
              color: AppColors.grayLight,
              spreadRadius: 1,
              blurRadius: 10,
              offset: Offset(0, 5), // changes position of shadow
            ),
          ],
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20), topRight: Radius.circular(20))),
      child: _emptyMessage(scrollController),
    );
  }

  Widget _emptyMessage(ScrollController scrollController) {
    return SingleChildScrollView(
      controller: scrollController,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _bar(),
          /*_title("Distancia"),
          Slider(
            min: 0.0,
            max: 100.0,
            value: _distance,
            onChanged: (value) {
              setState(() {
                _distance = value;
              });
            },
          ),*/
          _title("Servicios"),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Wrap(
              direction: Axis.horizontal,
              children: choiceChips(FacilitiesDatabase.facilities),
            ),
          ),
          const SizedBox(height: 20),
          _title("Rango de precios"),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: RangeSlider(
              values: _priceRange,
              min: 0,
              max: 10,
              divisions: 10,
              activeColor: AppColors.blue,
              inactiveColor: AppColors.grayLight,
              labels: RangeLabels(
                _priceRange.start.round().toString(),
                _priceRange.end.round().toString(),
              ),
              onChanged: (RangeValues values) {
                setState(() {
                  _priceRange = values;
                });
              },
            ),
          ),
          const SizedBox(height: 20),
          _title("Distancia máxima"),
          Slider(
            min: 0,
            max: 50,
            value: 10,
            activeColor: AppColors.blue,
            inactiveColor: AppColors.grayLight,
            onChanged: (newValue) {

            }
          )
        ],
      ),
    );
  }

  Widget _bar() {
    return GestureDetector(
      onTap: close,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.only(top: 20),
        color: AppColors.transparent,
        child: Column(
          children: [
            const SizedBox(height: 5),
            Container(
              width: 80,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.grayLight,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _title(String text) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 10),
      child: Text(text, style: Styles.defaultLarge(AppColors.black)),
    );
  }

  List<Widget> choiceChips(List<Facility> list) {
    List<Widget> chips = [];
    for (int i = 0; i < list.length; i++) {
      Widget item = Padding(
        padding: const EdgeInsets.only(left: 5, right: 5),
        child: ChoiceChip(
          label: Text(list[i].name),
          labelStyle: TextStyle(color: _selected.contains(list[i].id)? AppColors.white: AppColors.grayDark),
          backgroundColor: AppColors.grayLight,
          selected: _selected.contains(list[i].id),
          selectedColor: AppColors.blue,
          onSelected: (bool value) {
            setState(() {
              if (_selected.contains(list[i].id)) {
                _selected.remove(list[i].id);
              } else {
                _selected.add(list[i].id);
              }
            });
          },
        ),
      );
      chips.add(item);
    }
    return chips;
  }

}
