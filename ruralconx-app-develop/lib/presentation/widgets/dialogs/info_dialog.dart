import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';

class InfoDialog {

  BuildContext context;
  String title, message;

  InfoDialog(this.context, this.title, this.message);

  void show() {
    showDialog(
      context: context,
      barrierDismissible: false,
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

                title: _titleWidget(),

                content: SizedBox(
                  height: 200,
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    children: [
                      _messageWidget(),
                      const SizedBox(height: 30),
                      RoundedButton(
                          text: "Aceptar",
                          color: AppColors.blue,
                          onPressed: () {
                            Navigator.pop(context);
                          }),
                    ],
                  ),
                ),
              );
            }
        );
      },
    );
  }

  Widget _titleWidget() {
    return Center(
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: Styles.defaultLarge(AppColors.blue),
          )
      ),
    );
  }

  Widget _messageWidget() {
    return Center(
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: Styles.defaultNormal(AppColors.grayDark),
          )
      ),
    );
  }

}