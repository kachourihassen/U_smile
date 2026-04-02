// ButtonSwipeParrainage.dart - Updated widget with the new class name

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:slide_action/slide_action.dart';
import 'package:usmile/core/colors/app_const.dart';

// ignore: must_be_immutable
class ButtonSwipeParrainage extends StatefulWidget {
  ButtonSwipeParrainage({super.key, required this.title, required this.action});
  String title;
  Function? action;

  @override
  State<ButtonSwipeParrainage> createState() => _ButtonSwipeParrainageState();
}

class _ButtonSwipeParrainageState extends State<ButtonSwipeParrainage> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 350.w,
      height: 60.h,
      child: SlideAction(
        thumbWidth: 380,
        trackBuilder: (context, state) {
          return Container(
            decoration: BoxDecoration(
              border: Border.all(
                width: 2,
                color: Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xFFE3E3E3).withOpacity(0.25)
                    : Colors.transparent,
              ),
              borderRadius: BorderRadius.circular(31.r),
              color: Theme.of(context).brightness == Brightness.dark
                  ? const Color(0xFF3E3F4A).withOpacity(0.28)
                  : Colors.white,
            ),
            child: Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: EdgeInsets.only(right: 20.w),
                child: SvgPicture.asset(
                  Theme.of(context).brightness == Brightness.light
                      ? "assets/images/arrows_btn_right.svg"
                      : "assets/images/arrow_btn_right_dark.svg",
                ),
              ),
            ),
          );
        },
        thumbBuilder: (context, state) {
          return Padding(
            padding: const EdgeInsets.all(2.0),
            child: Container(
              width: 174.w,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [
                  AppConst.slidebtnleft,
                  AppConst.slidebtncenter,
                  AppConst.slidebtnright
                ]),
                borderRadius: BorderRadius.circular(31.r),
              ),
              child: Center(
                  child: Text(
                widget.title,
                style: TextStyle(fontSize: 14.sp, color: Colors.white),
              )),
            ),
          );
        },
        action: () {
          widget.action!();
        },
      ),
    );
  }
}
