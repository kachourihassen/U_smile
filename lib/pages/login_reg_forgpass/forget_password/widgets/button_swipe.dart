import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:slide_action/slide_action.dart';
import 'package:usmile/core/colors/app_const.dart';

class SwipeableButton extends StatefulWidget {
  final String title;
  final Function? action;

  const SwipeableButton({Key? key, required this.title, required this.action})
      : super(key: key);

  @override
  State<SwipeableButton> createState() => _SwipeableButtonState();
}

class _SwipeableButtonState extends State<SwipeableButton> {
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
              border:
                  Border.all(color: Colors.white.withOpacity(0.25), width: 2),
              borderRadius: BorderRadius.circular(31.r),
              color: AppConst.btn_bg.withOpacity(0.25),
            ),
            child: Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: EdgeInsets.only(right: 20.w),
                child: SvgPicture.asset("assets/images/arrows_btn_right.svg"),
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
                color: Colors.white,
                borderRadius: BorderRadius.circular(31.r),
              ),
              child: Center(
                child: Text(
                  widget.title,
                  style: TextStyle(fontSize: 14.sp, color: AppConst.text),
                ),
              ),
            ),
          );
        },
        action: () {
          debugPrint("Hello World");
          widget.action!();
        },
      ),
    );
  }
}
