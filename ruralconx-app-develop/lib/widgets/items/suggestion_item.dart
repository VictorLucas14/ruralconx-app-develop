import 'package:flutter/material.dart';
import 'package:ruralconx/domain/entities/suggestion.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/constants.dart';
import 'package:ruralconx/utils/icons.dart';

class SuggestionItem extends StatelessWidget {

  final Suggestion suggestion;
  final Function? onPressed;

  const SuggestionItem(
      {Key? key,
      required this.suggestion,
      this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      child: GestureDetector(
        onTap: onPressed as void Function()?,
        child: Row(
          children: [
            Icon(suggestion.type == Constants.suggestionFav? AppIcons.star: AppIcons.history, color: AppColors.black),
            const SizedBox(width: 5),
            Text(suggestion.name, style: const TextStyle(color: AppColors.black)),
          ],
        ),
      ),
    );
  }

}
