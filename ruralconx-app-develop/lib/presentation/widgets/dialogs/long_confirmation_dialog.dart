import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/icons.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';

class LongConfirmationDialog {

  BuildContext context;
  IconData icon;
  String title;
  String description;
  Function? onAccept;

  LongConfirmationDialog(this.context, this.icon, this.title, this.description, {this.onAccept});

  void show() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
            builder: (context, setState) {
              return AlertDialog(
                insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                titlePadding: EdgeInsets.zero,
                contentPadding: EdgeInsets.zero,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                title: _content(),

                //content: _buttons(),
              );
            }
        );
      },
    );
  }

  Widget _content() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Align(alignment: Alignment.centerRight, child: Icon(AppIcons.close))
          ),
          _icon(),
          const SizedBox(height: 20),
          _titleText(),
          const SizedBox(height: 20),
          _descriptionText(),
          const SizedBox(height: 20),
          _buttons()
        ],
      ),
    );
  }

  Widget _icon() {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.blue.withAlpha(50),
      ),
      child: Center(
        child: Icon(
          icon,
          color: AppColors.blue,
          size: 50,
        ),
      ),
    );
  }

  Widget _titleText() {
    return Text(
      title,
      textAlign: TextAlign.center,
      style: Styles.defaultExtraLarge(AppColors.black),
    );
  }

  Widget _descriptionText() {
    return Text(
      description,
      textAlign: TextAlign.center,
      style: Styles.defaultNormal(AppColors.grayDark),
    );
  }

  Widget _buttons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: RoundedButton(
            text: "Aceptar",
            color: AppColors.blue,
            onPressed: () {
              Navigator.pop(context);
              onAccept!();
            },
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: RoundedButton(
            text: "Luego",
            textColor: AppColors.blue,
            color: AppColors.white,
            stroke: true,
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
      ],
    );
  }


}