import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomProgressBar extends StatelessWidget {
  final double initialValue;
  final double currentValue;
  final double width;
  final double height;
  final Color backgroundColor;
  final Color progressColor;
  final double borderRadius;
  final Color borderColor;

  const CustomProgressBar({
    Key? key,
    required this.initialValue,
    required this.currentValue,
    required this.width,
    required this.height,
    required this.backgroundColor,
    required this.progressColor,
    required this.borderRadius,
    required this.borderColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double progressPercentage = (currentValue / initialValue).clamp(0.0, 1.0);

    return Column(
      children: [
        Center(
          child: Text(
            '${(progressPercentage * 100).toInt()}%',
            style: TextStyle(
              color: Colors.white,
              fontFamily: 'Montserrat',
              fontSize: 14.sp,
            ),
          ),
        ),
        SizedBox(height: 5.h),
        Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(borderRadius),
            color: Colors.black.withOpacity(0.14),
          ),
          child: Stack(
            children: <Widget>[
              Padding(
                padding: EdgeInsets.only(
                    top: 3.5.h, bottom: 3.5.h, left: 6.w, right: 6.w),
                child: Container(
                  width: width * progressPercentage,
                  height: height,
                  alignment: Alignment.centerLeft,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(7.r)),
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class CustomProgressBarLevel extends StatelessWidget {
  final double initialValue;
  final double currentValue;
  final double width;
  final double height;
  final Color backgroundColor;
  final Color progressColor;
  final double borderRadius;
  final Color borderColor;

  const CustomProgressBarLevel({
    Key? key,
    required this.initialValue,
    required this.currentValue,
    required this.width,
    required this.height,
    required this.backgroundColor,
    required this.progressColor,
    required this.borderRadius,
    required this.borderColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double progressPercentage =
            (currentValue / initialValue).clamp(0.0, 1.0);
        double progressBarWidth = constraints.maxWidth * progressPercentage;

        return Column(
          children: [
            Container(
              width: width,
              height: height,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(borderRadius),
                color: Colors.black.withOpacity(0.14),
              ),
              child: Stack(
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.only(
                      top: .25.h,
                      bottom: .25.h,
                    ),
                    child: Container(
                      width: progressBarWidth,
                      height: height,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(7.r)),
                        gradient: LinearGradient(
                          colors: [
                            Color(0xff511DE3),
                            Color(0xff6124E6),
                            Color(0xffA845F4),
                            Color(0xffDEADF9),
                          ],
                          begin: Alignment.bottomLeft,
                          end: Alignment.topRight,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: height * .2,
            ),
            Padding(
              padding: const EdgeInsets.only(right: 12, top: 5),
              child: Align(
                alignment: Alignment.bottomRight,
                child: Text(
                  '${(progressPercentage * 100).toInt()}%',
                  style: TextStyle(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Color(0xffA845F4)
                        : Colors.white,
                    fontFamily: 'Montserrat',
                    fontSize: 14.sp,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
