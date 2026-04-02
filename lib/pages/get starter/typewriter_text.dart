import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:usmile/core/colors/app_const.dart';

class TypewriterWidget extends StatefulWidget {
  final String text;
  final Duration duration;

  TypewriterWidget({required this.text, required this.duration});

  @override
  _TypewriterWidgetState createState() => _TypewriterWidgetState();
}

class _TypewriterWidgetState extends State<TypewriterWidget> {
  late Timer _timer;
  int _textIndex = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(widget.duration, _updateText);
  }

  void _updateText(Timer timer) {
    setState(() {
      if (_textIndex >= widget.text.length) {
        timer.cancel();
        return;
      }

      _textIndex++;
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(boxShadow: [
        BoxShadow(
          color: Colors.grey,
          blurRadius: 4.0.r,
          offset: const Offset(2.0, 2.0),
        ),
      ], color: Colors.white, borderRadius: BorderRadius.circular(20.r)),
      child: Align(
          alignment: Alignment.topLeft,
          child: DefaultTextStyle(
            style: TextStyle(
              fontSize: 14.sp,
              color: AppConst.text,
              fontFamily: "Montserrat",
            ),
            textAlign: TextAlign.center,
            child: Text(
              widget.text.substring(0, _textIndex),
            ),
          )),
    );
  }
}
