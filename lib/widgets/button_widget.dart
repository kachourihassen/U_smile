// 📄 lib/widgets/button_widget.dart

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:slide_action/slide_action.dart';
import 'package:usmile/core/colors/app_const.dart';

// ignore: must_be_immutable
class Button_swipe extends StatefulWidget {
  Button_swipe({super.key, required this.title, required this.action});
  String title;
  Function? action;

  @override
  State<Button_swipe> createState() => _Button_swipeState();
}

class _Button_swipeState extends State<Button_swipe> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 350.w,
      height: 60.h,
      child: SlideAction(
        snapAnimationDuration: const Duration(milliseconds: 400),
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
                  : AppConst.slidebtn,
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
            padding: const EdgeInsets.all(3.0),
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
                child: isLoading
                    //change this to custom circular indicator
                    ? Center(
                        child: LoadingAnimationWidget.staggeredDotsWave(
                          color: Colors.white,
                          size: 30,
                        ),
                      )
                    : FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: Text(
                            widget.title,
                            style:
                                TextStyle(fontSize: 14.sp, color: Colors.white),
                          ),
                        ),
                      ),
              ),
            ),
          );
        },
        action: () {
          if (!isLoading && mounted) {
            setState(() {
              isLoading = true;
              widget.action!();
            });

            performAsyncAction().then((_) {
              if (mounted) {
                setState(() {
                  isLoading = false;
                });
              }
            });
          }
        },
      ),
    );
  }

  Future<void> performAsyncAction() async {
    // Simulate an asynchronous action, replace this with your actual logic
    await Future.delayed(const Duration(seconds: 1));
    debugPrint("Async action complete");
  }
}

// ignore: must_be_immutable
class Button_swipeDash extends StatefulWidget {
  Button_swipeDash({super.key, required this.title, required this.action});
  String title;
  Function? action;

  @override
  State<Button_swipeDash> createState() => _Button_swipeDashState();
}

class _Button_swipeDashState extends State<Button_swipeDash> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 110.w,
      height: 45.h,
      child: SlideAction(
        snapAnimationDuration: const Duration(milliseconds: 50),
        thumbWidth: 100.w,
        trackBuilder: (context, state) {
          return Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.28),
              borderRadius: BorderRadius.circular(22.r),
            ),
            child: Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: EdgeInsets.only(right: 10.w),
                child: SvgPicture.asset("assets/images/arrows_dash.svg"),
              ),
            ),
          );
        },
        thumbBuilder: (context, state) {
          return Container(
            margin: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: Colors.white,
              boxShadow: const [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 8,
                ),
              ],
            ),
            child: Center(
              child: Text(
                widget.title,
                style: TextStyle(
                  color: const Color(0xFF6024E6),
                  fontSize: 7.sp,
                ),
              ),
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
