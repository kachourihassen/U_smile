// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class DotsRow extends StatelessWidget {
  final Color? firstContainer;
 final  Color? secondContainer;
  final Color? thirdContainer;

  const DotsRow({
    Key? key,
    this.firstContainer,
    this.secondContainer,
    this.thirdContainer,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(
        width: 10.w,
        height: 10.h,
        decoration:
            BoxDecoration(shape: BoxShape.circle, color: firstContainer),
      ),
      SizedBox(width: 20.w),
      Container(
        width: 10.w,
        height: 10.h,
        decoration:
            BoxDecoration(shape: BoxShape.circle, color: secondContainer),
      ),
      SizedBox(width: 20.w),
      Container(
        width: 10.w,
        height: 10.h,
        decoration:
            BoxDecoration(shape: BoxShape.circle, color: thirdContainer),
      ),
    ]);
  }
}
