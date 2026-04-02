import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class DashboardButton extends StatelessWidget {
  final String svgPath;
  const DashboardButton({
    super.key, required this.svgPath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        width: 40.w,
        height: 40.h,
        decoration: BoxDecoration(
            shape: BoxShape.circle, color: Color(0xffC989F8)),
        child: Padding(
          padding: EdgeInsets.all(4),
          child: Container(
            width: 26.w,
            height: 26.h,
            decoration: BoxDecoration(
                shape: BoxShape.circle, color: Colors.white),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(svgPath),
            ),
          ),
        ));
  }
}