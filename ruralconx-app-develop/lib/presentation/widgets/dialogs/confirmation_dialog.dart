import 'dart:async';
import 'package:flutter/material.dart';
import 'package:ruralconx/utils/colors.dart';
import 'package:ruralconx/utils/log.dart';
import 'package:ruralconx/utils/styles.dart';
import 'package:ruralconx/widgets/buttons/rounded_button.dart';

class ConfirmationDialog {

  late BuildContext _context;
  late String _message;
  late int _countdown;
  Function? _onAccept;
  late Function _setState;
  late Timer _timer;

  ConfirmationDialog(BuildContext context, String message, {int countdown = 0, Function? onAccept}) {
    _context = context;
    _message = message;
    _countdown = countdown;
    _onAccept = onAccept;

    if (countdown > 0) {
      _startCountdown();
    }
  }

  void show() {
    showDialog(
      context: _context,
      builder: (context) {
        return StatefulBuilder(
            builder: (context, setState) {
              _setState = setState;
              return AlertDialog(
                insetPadding: const EdgeInsets.symmetric(horizontal: 20),
                titlePadding: EdgeInsets.zero,
                contentPadding: EdgeInsets.zero,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                title: _messageWidget(),

                content: Container(
                  height: 80,
                  width: MediaQuery.of(context).size.width,
                  padding: const EdgeInsets.only(bottom: 40),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      RoundedButton(
                          text: _countdown! <= 0? "Si": "Si ($_countdown)",
                          color: _countdown! <= 0? AppColors.blue: AppColors.grayLight,
                          onPressed: () {
                            if (_countdown! <= 0) {
                              Navigator.pop(context);
                              _onAccept!();
                            }
                          }),
                      RoundedButton(
                          text: "No",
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

  void _startCountdown() async {
    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (Timer timer) {
        Log.info(_countdown);
        _setState((){
          if (_countdown == 0) {
            _timer.cancel();
          } else {
            _countdown--;
          }
        });
      },
    );
  }

  Widget _messageWidget() {
    return Center(
      child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Text(
            _message,
            textAlign: TextAlign.center,
            style: Styles.defaultNormal(AppColors.blue),
          )
      ),
    );
  }

}