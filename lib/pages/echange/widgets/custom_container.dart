import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomContainer extends StatelessWidget {
  final Color? borderColor;
  final String svgPath;
  final String iconPath;
  final String firstText;
  final String secondText;
  final Color? color;
  final Color? firstTextColor;
  final Color? secondTextColor;

  const CustomContainer({
    super.key,
    required this.svgPath,
    required this.iconPath,
    required this.firstText,
    required this.secondText,
    this.color,
    this.firstTextColor,
    this.secondTextColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(width: 1, color: borderColor ?? Colors.transparent),
        color: color,
        borderRadius: BorderRadius.circular(25.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
        child: Row(
          children: [
            Container(
              height: 60.h,
              width: 60.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18.r),
                color: Colors.white,
              ),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: SvgPicture.asset(
                  svgPath,
                  // "assets/images/ucoin_blue.svg",
                ),
              ),
            ),
            SizedBox(width: 10.w),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 15.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (iconPath.isNotEmpty)
                    Row(
                      children: [
                        SvgPicture.asset(
                          iconPath,
                        ),
                        SizedBox(width: 5.w),
                        Text(
                          firstText,
                          style: TextStyle(
                            color: firstTextColor,
                            fontSize: 12.sp,
                          ),
                        ),
                      ],
                    )
                  else
                    Text(
                      firstText,
                      style: TextStyle(
                        color: firstTextColor,
                        fontSize: 12.sp,
                      ),
                    ),
                  Text(
                    secondText,
                    style: TextStyle(
                      color: secondTextColor,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
