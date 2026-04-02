import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'dart:async';

import '../internationalization/translation_controller.dart';

class TimerButton extends StatefulWidget {
  final VoidCallback? onTap;

  const TimerButton({Key? key, this.onTap}) : super(key: key);

  @override
  _TimerButtonState createState() => _TimerButtonState();
}

class _TimerButtonState extends State<TimerButton> {
  bool isEnabled = true;
  int timerDuration = 30;
  int clickCount = 0;
  late Timer _timer;
  final TranslationController _translationController = Get.find();

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: ButtonStyle(
        foregroundColor: MaterialStateProperty.all(Colors.transparent),
        overlayColor: MaterialStateProperty.all(Colors.transparent),
      ),
      onPressed: isEnabled
          ? () {
              startTimer();
              widget.onTap?.call();
            }
          : null,
      child: buildButtonChild(),
    );
  }

  Widget buildButtonChild() {
    return isEnabled
        ? Text(
            _translationController.translations["pages"]["create_profile"]
                ["resend_code"],
            style: GoogleFonts.poppins(
              color: AppConst.green,
              fontSize: 12.0,
              fontWeight: FontWeight.bold,
            ),
          )
        : AnimatedOpacity(
            opacity: 1.0,
            duration: Duration(milliseconds: 500),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  '${_translationController.translations["pages"]["create_profile"]["resend_code"]} ${formatDuration(timerDuration)}',
                  style: GoogleFonts.poppins(
                    color: AppConst.green,
                    fontSize: 12.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          );
  }

  void startTimer() {
    setState(() {
      isEnabled = false;
      clickCount++;
    });

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (timerDuration == 1) {
        setState(() {
          isEnabled = true;
          timer.cancel();
          updateTimerDuration();
        });
      } else {
        setState(() {
          timerDuration--;
        });
      }
    });
  }

  void updateTimerDuration() {
    switch (clickCount) {
      case 1:
        timerDuration = 60;
        break;
      case 2:
        timerDuration = 300;
        break;
      case 3:
        timerDuration = 3600;
        clickCount = 0;
        break;
    }
  }

  String formatDuration(int seconds) {
    Duration duration = Duration(seconds: seconds);
    return '${duration.inMinutes}:${(duration.inSeconds % 60).toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }
}
