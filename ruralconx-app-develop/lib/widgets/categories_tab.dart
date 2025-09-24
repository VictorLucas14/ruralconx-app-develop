import 'package:flutter/material.dart';
import 'package:ruralconx/widgets/items/category_item.dart';

class CategoriesTab extends StatefulWidget {

  final List<Widget> categories;

  const CategoriesTab({Key? key, required this.categories}): super(key: key);

  @override
  State<StatefulWidget> createState() => _CategoriesTabState();

}

class _CategoriesTabState extends State<CategoriesTab> {

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: widget.categories,
      ),
    );
  }

}
