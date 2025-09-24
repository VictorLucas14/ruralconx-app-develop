import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';

class SearchBar extends StatelessWidget {

  final String? hint;
  final TextEditingController? controller;
  final Function? onTextChanged;

  const SearchBar({Key? key, this.hint, this.controller, this.onTextChanged}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(25, 2, 10, 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        border: Border.all(
          color: AppColors.gray
        ),
      ),
      child: TextField(
        controller: controller,
        onChanged: (text) => onTextChanged!(text), // TODO: considerar cambiar esto para que no busque con cada caracter nuevo
        decoration: InputDecoration(
          //contentPadding: const EdgeInsets.only(top: 15),
          border: InputBorder.none,
          icon: const Icon(AppIcons.search, color: AppColors.gray),
          hintText: hint,
          hintStyle: const TextStyle(color: AppColors.gray),
          //TODO: meter
          suffixIcon: controller!.text.isNotEmpty
              ? IconButton(
                onPressed: () {
                  controller!.clear();
                  onTextChanged!("");
                },
                icon: const Icon(AppIcons.close, color: AppColors.gray),
              )
              : null,
        ),
      ),
    );
  }

}
